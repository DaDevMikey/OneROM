package com.monsterrom.updater.service

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.net.wifi.WifiManager
import android.os.Build
import android.os.Environment
import android.os.IBinder
import android.os.PowerManager
import android.os.SystemClock
import androidx.core.app.NotificationCompat
import com.monsterrom.updater.R
import com.monsterrom.updater.data.PrefManager
import com.monsterrom.updater.ui.MainActivity
import com.monsterrom.updater.utils.RootUtils
import com.monsterrom.updater.utils.SystemUtils
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.launch
import java.io.File
import java.io.BufferedOutputStream
import java.io.FileOutputStream
import java.net.HttpURLConnection
import java.net.URL

sealed class DownloadState {
    data object Idle : DownloadState()
    data class Downloading(
        val progress: Int,
        val downloadedBytes: Long,
        val totalBytes: Long,
        val speedBps: Long = 0L,
        val etaSeconds: Long = -1L,
    ) : DownloadState()
    data class Paused(val progress: Int, val downloadedBytes: Long, val totalBytes: Long, val url: String, val version: String, val sha256: String) : DownloadState()
    data object Verifying : DownloadState()
    data class Completed(val filePath: String, val version: String) : DownloadState()
    data class Error(val message: String) : DownloadState()
}

class OtaDownloadService : Service() {
    private val serviceScope = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    private var downloadJob: Job? = null
    @Volatile
    private var cancelled = false
    @Volatile
    private var paused = false
    @Volatile
    private var activeRunId = 0L
    @Volatile
    private var activeConn: HttpURLConnection? = null
    private var currentUrl = ""
    private var currentVersion = ""
    private var currentSha = ""

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_START -> {
                val url = intent.getStringExtra(EXTRA_URL) ?: return START_NOT_STICKY
                val version = intent.getStringExtra(EXTRA_VERSION) ?: "update"
                val expectedSha = intent.getStringExtra(EXTRA_SHA256).orEmpty()
                val runId = ++activeRunId
                currentUrl = url
                currentVersion = version
                currentSha = expectedSha
                paused = false
                cancelled = false
                val oldConn = activeConn
                activeConn = null
                serviceScope.launch { runCatching { oldConn?.disconnect() } }
                startForeground(NOTIF_ID, buildNotification(0, getString(R.string.status_downloading)))
                startDownload(runId, url, version, expectedSha)
            }
            ACTION_PAUSE -> {
                paused = true
                cancelled = true
                val oldConn = activeConn
                activeConn = null
                downloadJob?.cancel()
                serviceScope.launch { runCatching { oldConn?.disconnect() } }
                val cur = _state.value
                val (pct, dl, tot) = when (cur) {
                    is DownloadState.Downloading -> Triple(cur.progress, cur.downloadedBytes, cur.totalBytes)
                    is DownloadState.Paused -> Triple(cur.progress, cur.downloadedBytes, cur.totalBytes)
                    else -> Triple(0, 0L, 0L)
                }
                _state.value = DownloadState.Paused(pct, dl, tot, currentUrl, currentVersion, currentSha)
                stopForeground(STOP_FOREGROUND_REMOVE)
                stopSelf()
            }
            ACTION_START_SIMULATED -> {
                val version = intent.getStringExtra(EXTRA_VERSION) ?: "9.5.3"
                startForeground(NOTIF_ID, buildNotification(0, getString(R.string.status_downloading)))
                startSimulatedDownload(version)
            }
            ACTION_CANCEL -> {
                val verToDelete = currentVersion
                ++activeRunId
                paused = false
                cancelled = true
                val oldConn = activeConn
                activeConn = null
                downloadJob?.cancel()
                val dlDir = SystemUtils.getDownloadDir(applicationContext)
                val prefs = PrefManager(applicationContext)
                prefs.downloadedZipPath = null
                prefs.downloadedVersion = null
                prefs.downloadedFromBuild = null
                _state.value = DownloadState.Idle
                serviceScope.launch {
                    runCatching { oldConn?.disconnect() }
                    if (verToDelete.isNotBlank()) {
                        runCatching { File(dlDir, "OneROM_${verToDelete}.zip.part").delete() }
                        runCatching { File(dlDir, "OneROM_${verToDelete}.zip").delete() }
                    }
                    runCatching {
                        dlDir.listFiles()?.forEach { f ->
                            if (f.isFile && (f.name.endsWith(".part") || f.name.startsWith("OneROM_") && f.name.endsWith(".zip"))) {
                                f.delete()
                            }
                        }
                    }
                }
                stopForeground(STOP_FOREGROUND_REMOVE)
                stopSelf()
            }
        }
        return START_NOT_STICKY
    }

    private fun startSimulatedDownload(version: String) {
        cancelled = false
        downloadJob?.cancel()
        downloadJob = serviceScope.launch {
            val totalBytes = 6_400L * 1024L * 1024L
            try {
                for (pct in 0..100 step 2) {
                    if (cancelled) return@launch
                    val downloaded = (totalBytes * pct) / 100L
                    _state.value = DownloadState.Downloading(pct, downloaded, totalBytes)
                    updateNotification(pct, "$pct%")
                    kotlinx.coroutines.delay(150L)
                }
                if (cancelled) return@launch
                stopForeground(STOP_FOREGROUND_REMOVE)
                _state.value = DownloadState.Completed("/storage/emulated/0/Download/OneROMUpdater/OneROM_${version}.zip", version)
            } catch (_: kotlinx.coroutines.CancellationException) {
                // Cancelled by user
            } finally {
                if (cancelled) {
                    stopForeground(STOP_FOREGROUND_REMOVE)
                }
                stopSelf()
            }
        }
    }

    private fun startDownload(runId: Long, urlStr: String, version: String, expectedSha: String) {
        downloadJob?.cancel()
        downloadJob = serviceScope.launch {
            val outDir = SystemUtils.getDownloadDir(applicationContext)
            val outFile = File(outDir, "OneROM_${version}.zip")
            val tempFile = File(outDir, "OneROM_${version}.zip.part")

            val powerManager = getSystemService(PowerManager::class.java)
            val wakeLock = powerManager?.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "OneROMUpdater::OtaDownload")?.apply {
                setReferenceCounted(false)
                acquire(60L * 60L * 1000L)
            }
            val wifiManager = applicationContext.getSystemService(WifiManager::class.java)
            @Suppress("DEPRECATION")
            val wifiLock = wifiManager?.createWifiLock(WifiManager.WIFI_MODE_FULL_HIGH_PERF, "OneROMUpdater::OtaWifi")?.apply {
                setReferenceCounted(false)
                acquire()
            }

            var conn: HttpURLConnection? = null
            try {
                if (urlStr.isBlank()) {
                    throw IllegalStateException("Empty download URL")
                }

                val maxRetries = 5
                var attempt = 0
                var lastError: Exception? = null
                while (runId == activeRunId && !cancelled && !paused) {
                    try {
                        val existingBytes = if (tempFile.exists()) tempFile.length() else 0L
                        val headers = buildMap {
                            put("Accept-Encoding", "identity")
                            if (existingBytes > 0L) {
                                put("Range", "bytes=$existingBytes-")
                            }
                        }
                        conn?.disconnect()
                        conn = SystemUtils.openHttpConnectionWithRedirects(
                            urlStr = urlStr,
                            connectTimeoutMs = 20_000,
                            readTimeoutMs = 60_000,
                            extraHeaders = headers,
                        )
                        if (runId == activeRunId) {
                            activeConn = conn
                        } else {
                            conn?.disconnect()
                            return@launch
                        }
                        val code = conn.responseCode
                        if (code == 416 && existingBytes > 0L) {
                            break
                        }
                        if (code !in 200..299) {
                            throw IllegalStateException("HTTP $code")
                        }
                        val contentType = conn.contentType.orEmpty()
                        if (contentType.startsWith("text/html", ignoreCase = true)) {
                            throw IllegalStateException("URL returned HTML instead of ZIP")
                        }

                        val isResume = code == HttpURLConnection.HTTP_PARTIAL && existingBytes > 0L
                        val remaining = conn.contentLengthLong
                        val total = if (remaining > 0L) {
                            if (isResume) existingBytes + remaining else remaining
                        } else {
                            -1L
                        }
                        var downloaded = if (isResume) existingBytes else 0L
                        var lastNotifPct = -1
                        var lastUiPct = -1
                        var lastEmitMs = 0L
                        var speedWindowStartMs = SystemClock.elapsedRealtime()
                        var speedWindowStartBytes = downloaded
                        var smoothedSpeedBps = 0.0

                        conn.inputStream.use { input ->
                            BufferedOutputStream(FileOutputStream(tempFile, isResume), 512 * 1024).use { output ->
                                val buf = ByteArray(262_144)
                                while (!cancelled) {
                                    val n = input.read(buf)
                                    if (n <= 0) break
                                    output.write(buf, 0, n)
                                    downloaded += n
                                    val pct = if (total > 0L) ((downloaded * 100L) / total).toInt().coerceIn(0, 100) else 0
                                    val now = SystemClock.elapsedRealtime()
                                    val dt = now - speedWindowStartMs
                                    if (dt >= 500L) {
                                        val instantBps = ((downloaded - speedWindowStartBytes) * 1000.0) / dt
                                        smoothedSpeedBps = if (smoothedSpeedBps <= 0.0) instantBps else (smoothedSpeedBps * 0.7 + instantBps * 0.3)
                                        speedWindowStartMs = now
                                        speedWindowStartBytes = downloaded
                                    }
                                    val speedBps = smoothedSpeedBps.toLong().coerceAtLeast(0L)
                                    val etaSec = if (total > 0L && speedBps > 0L) {
                                        ((total - downloaded).coerceAtLeast(0L)) / speedBps
                                    } else {
                                        -1L
                                    }
                                    if (runId != activeRunId || cancelled || paused) break
                                    if (pct != lastUiPct || now - lastEmitMs >= 300L) {
                                        lastUiPct = pct
                                        lastEmitMs = now
                                        _state.value = DownloadState.Downloading(pct, downloaded, total, speedBps, etaSec)
                                    }
                                    if (pct != lastNotifPct && pct % 2 == 0) {
                                        lastNotifPct = pct
                                        val speedStr = if (speedBps > 0L) " • ${formatSpeed(speedBps)}" else ""
                                        val etaStr = if (etaSec >= 0L) " • ${formatEta(etaSec)}" else ""
                                        updateNotification(pct, "$pct%$speedStr$etaStr")
                                    }
                                }
                                output.flush()
                            }
                        }
                        lastError = null
                        break
                    } catch (e: Exception) {
                        if (cancelled || e is kotlinx.coroutines.CancellationException) throw e
                        lastError = e
                        attempt++
                        if (attempt > maxRetries) throw e
                        val backoffMs = minOf(15_000L, 1_500L shl (attempt - 1))
                        kotlinx.coroutines.delay(backoffMs)
                    }
                }
                if (runId != activeRunId) return@launch
                if (lastError != null && !cancelled && !paused) throw lastError

                if (cancelled || paused) {
                    if (!paused) {
                        tempFile.delete()
                        _state.value = DownloadState.Idle
                    }
                    return@launch
                }

                if (outFile.exists()) outFile.delete()
                if (!tempFile.renameTo(outFile)) {
                    throw IllegalStateException("Failed to finalize file")
                }

                if (expectedSha.isNotBlank()) {
                    _state.value = DownloadState.Verifying
                    updateNotification(100, getString(R.string.status_verifying))
                    val actual = RootUtils.sha256(outFile)
                    if (!actual.equals(expectedSha, ignoreCase = true)) {
                        outFile.delete()
                        _state.value = DownloadState.Error(getString(R.string.sha_mismatch))
                        return@launch
                    }
                }

                val prefs = PrefManager(applicationContext)
                prefs.downloadedZipPath = outFile.absolutePath
                prefs.downloadedVersion = version
                prefs.downloadedFromBuild = "${SystemUtils.getInstalledVersion()}|${Build.FINGERPRINT}"
                _state.value = DownloadState.Completed(outFile.absolutePath, version)
            } catch (e: kotlinx.coroutines.CancellationException) {
                if (runId == activeRunId && !paused) {
                    runCatching { tempFile.delete() }
                    _state.value = DownloadState.Idle
                }
            } catch (e: Exception) {
                if (runId == activeRunId && !paused) {
                    runCatching { tempFile.delete() }
                }
                if (runId == activeRunId && !cancelled && !paused) {
                    _state.value = DownloadState.Error(e.message ?: "Download error")
                }
            } finally {
                if (activeConn === conn) activeConn = null
                runCatching { conn?.disconnect() }
                runCatching { if (wakeLock?.isHeld == true) wakeLock.release() }
                runCatching { if (wifiLock?.isHeld == true) wifiLock.release() }
                if (runId == activeRunId) {
                    runCatching { stopForeground(STOP_FOREGROUND_REMOVE) }
                    stopSelf()
                }
            }
        }
    }

    private fun ensureChannel() {
        val nm = getSystemService(NotificationManager::class.java) ?: return
        if (nm.getNotificationChannel(CHANNEL_ID) == null) {
            nm.createNotificationChannel(
                NotificationChannel(
                    CHANNEL_ID,
                    getString(R.string.notif_channel_name),
                    NotificationManager.IMPORTANCE_LOW
                )
            )
        }
    }

    private fun buildNotification(progress: Int, text: String): Notification {
        ensureChannel()
        val pi = PendingIntent.getActivity(
            this,
            0,
            Intent(this, MainActivity::class.java),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )
        val nm = getSystemService(NotificationManager::class.java)
        return runCatching {
            val builder = Notification.Builder(this, CHANNEL_ID)
                .setSmallIcon(R.drawable.ic_update_status)
                .setContentTitle(getString(R.string.app_name))
                .setContentText(text)
                .setContentIntent(pi)
                .setOnlyAlertOnce(true)
                .setOngoing(true)
                .setCategory(Notification.CATEGORY_PROGRESS)
                .setProgress(100, progress, progress == 0)
            if (Build.VERSION.SDK_INT >= 36 && nm != null) {
                requestPromotedOngoingIfAvailable(builder, nm)
            }
            builder.build()
        }.getOrElse {
            NotificationCompat.Builder(this, CHANNEL_ID)
                .setSmallIcon(R.drawable.ic_update_status)
                .setContentTitle(getString(R.string.app_name))
                .setContentText(text)
                .setContentIntent(pi)
                .setOnlyAlertOnce(true)
                .setOngoing(true)
                .setProgress(100, progress, progress == 0)
                .build()
        }
    }

    private fun requestPromotedOngoingIfAvailable(
        builder: Notification.Builder,
        manager: NotificationManager,
    ) {
        val canPromote = runCatching {
            manager.javaClass
                .getMethod("canPostPromotedNotifications")
                .invoke(manager) as? Boolean
        }.getOrNull() == true
        if (!canPromote) return
        runCatching {
            builder.javaClass
                .getMethod("setRequestPromotedOngoing", Boolean::class.javaPrimitiveType!!)
                .invoke(builder, true)
        }
    }

    private fun updateNotification(progress: Int, text: String) {
        val nm = getSystemService(NotificationManager::class.java) ?: return
        nm.notify(NOTIF_ID, buildNotification(progress, text))
    }

    override fun onDestroy() {
        serviceScope.cancel()
        super.onDestroy()
    }

    companion object {
        private const val CHANNEL_ID = "monster_ota_download"
        private const val NOTIF_ID = 1001
        const val ACTION_START = "com.monsterrom.updater.START_DOWNLOAD"
        const val ACTION_START_SIMULATED = "com.monsterrom.updater.START_SIMULATED_DOWNLOAD"
        const val ACTION_PAUSE = "com.monsterrom.updater.PAUSE_DOWNLOAD"
        const val ACTION_CANCEL = "com.monsterrom.updater.CANCEL_DOWNLOAD"
        const val EXTRA_URL = "url"
        const val EXTRA_VERSION = "version"
        const val EXTRA_SHA256 = "sha256"

        private val _state = MutableStateFlow<DownloadState>(DownloadState.Idle)
        val state: StateFlow<DownloadState> = _state

        fun pause(context: Context) {
            val intent = Intent(context, OtaDownloadService::class.java).apply {
                action = ACTION_PAUSE
            }
            context.startService(intent)
        }

        fun formatSpeed(bps: Long): String {
            return when {
                bps >= 1024L * 1024L -> String.format("%.1f MB/s", bps / (1024f * 1024f))
                bps >= 1024L -> String.format("%.0f KB/s", bps / 1024f)
                else -> "$bps B/s"
            }
        }

        fun formatEta(seconds: Long): String {
            if (seconds < 0L) return ""
            val h = seconds / 3600L
            val m = (seconds % 3600L) / 60L
            val s = seconds % 60L
            return when {
                h > 0L -> "${h}h ${m}m left"
                m > 0L -> "${m}m ${s}s left"
                else -> "${s}s left"
            }
        }

        fun resetState() {
            _state.value = DownloadState.Idle
        }

        fun start(context: Context, url: String, version: String, sha256: String) {
            val intent = Intent(context, OtaDownloadService::class.java).apply {
                action = ACTION_START
                putExtra(EXTRA_URL, url)
                putExtra(EXTRA_VERSION, version)
                putExtra(EXTRA_SHA256, sha256)
            }
            context.startForegroundService(intent)
        }

        fun startSimulated(context: Context, version: String) {
            val intent = Intent(context, OtaDownloadService::class.java).apply {
                action = ACTION_START_SIMULATED
                putExtra(EXTRA_VERSION, version)
            }
            context.startForegroundService(intent)
        }

        fun cancel(context: Context) {
            val intent = Intent(context, OtaDownloadService::class.java).apply {
                action = ACTION_CANCEL
            }
            context.startService(intent)
        }
    }
}
