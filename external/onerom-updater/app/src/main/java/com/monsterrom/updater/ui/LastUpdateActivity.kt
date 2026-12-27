package com.monsterrom.updater.ui

import android.content.Intent
import android.content.res.Configuration
import android.graphics.Rect
import android.os.Build
import android.os.Bundle
import android.view.View
import android.view.ViewGroup
import android.widget.LinearLayout
import android.widget.Toast
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import androidx.core.view.ViewCompat
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.WindowInsetsControllerCompat
import com.monsterrom.updater.R
import com.monsterrom.updater.data.PrefManager
import com.monsterrom.updater.data.RomUpdateInfo
import com.monsterrom.updater.databinding.ActivityLastUpdateBinding
import com.monsterrom.updater.service.OtaDownloadService
import com.monsterrom.updater.utils.RootUtils
import com.monsterrom.updater.utils.SystemUtils
import java.net.HttpURLConnection
import java.net.URL

class LastUpdateActivity : AppCompatActivity() {

    private lateinit var binding: ActivityLastUpdateBinding

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityLastUpdateBinding.inflate(layoutInflater)
        WindowCompat.setDecorFitsSystemWindows(window, false)
        setContentView(binding.root)
        applyFullscreenIfNeeded()

        ViewCompat.setOnApplyWindowInsetsListener(binding.lastUpdateRoot) { _, insets ->
            val bars = insets.getInsets(WindowInsetsCompat.Type.systemBars() or WindowInsetsCompat.Type.displayCutout())
            (binding.floatingToolbar.layoutParams as? ViewGroup.MarginLayoutParams)?.let {
                it.topMargin = bars.top
                it.leftMargin = bars.left
                it.rightMargin = bars.right
                binding.floatingToolbar.layoutParams = it
            }
            binding.lastUpdateScroll.setPadding(
                bars.left,
                0,
                bars.right,
                bars.bottom
            )
            insets
        }

        setSupportActionBar(binding.toolbar)
        binding.toolbar.background = null
        supportActionBar?.apply {
            setDisplayHomeAsUpEnabled(true)
            setDisplayShowTitleEnabled(false)
        }

        applyHeroOrientation()
        setupFloatingToolbar()

        binding.floatingToolbar.setNestedScrollView(binding.lastUpdateScroll)
        val gradRect = Rect()
        binding.lastUpdateScroll.viewTreeObserver.addOnScrollChangedListener {
            binding.lastUpdateScroll.getHitRect(gradRect)
            val heroVisible = binding.heroImageTop.getLocalVisibleRect(gradRect)
            binding.gradationView.setBackgroundResource(
                if (heroVisible) R.drawable.edge_dark_gradation else R.drawable.edge_gradation_for_text
            )
            binding.floatingToolbar.invalidateBlurTargetView()
        }

        val prefs = PrefManager(this)
        val installedVersion = SystemUtils.getInstalledVersion()
        val shortVersion = SystemUtils.getEffectiveVersion(this)
        val baseVersion = SystemUtils.getBaseVersion()
        binding.tvLastUpdateOneui.text = "OneROM $shortVersion"

        val buildDate = SystemUtils.getFormattedBuildDate()
        val currentBuild = SystemUtils.getBuildDateYyyymmdd()

        val savedSize = if (prefs.lastInstalledLatest == currentBuild) prefs.lastInstalledSize.orEmpty() else ""
        val installTimeMs = resolveInstallTimeMs(prefs, installedVersion)
        updateSubtitleWithTime(installTimeMs, savedSize)

        if (prefs.lastInstalledTimeMs < Build.TIME || prefs.lastInstalledTimeVersion != installedVersion) {
            Thread {
                val recoveryMs = RootUtils.getLastRecoveryInstallTimeMs()
                if (recoveryMs != null && recoveryMs >= Build.TIME) {
                    prefs.lastInstalledTimeMs = recoveryMs
                    prefs.lastInstalledTimeVersion = installedVersion
                    runOnUiThread {
                        if (!isFinishing && !isDestroyed) {
                            updateSubtitleWithTime(recoveryMs, savedSize)
                        }
                    }
                }
            }.start()
        }

        val savedChangelog = if (prefs.lastInstalledLatest == currentBuild) {
            prefs.lastInstalledChangelog.orEmpty().trim()
        } else {
            ""
        }
        binding.tvLastUpdateChangelog.text = savedChangelog.ifBlank {
            getString(R.string.last_update_no_info)
        }
        if (savedChangelog.isBlank()) {
            val device = SystemUtils.getDeviceCodename()
            Thread {
                val urls = listOf(
                    prefs.resolveReleaseJsonUrl(device),
                    prefs.resolvePreReleaseJsonUrl(device),
                )
                var matchedChangelog = ""
                var matchedSize = ""
                for (u in urls) {
                    val conn = runCatching { SystemUtils.openHttpConnectionWithRedirects(u, 10_000, 10_000) }.getOrNull() ?: continue
                    try {
                        if (conn.responseCode in 200..299) {
                            val raw = conn.inputStream.bufferedReader().use { it.readText() }
                            val body = prefs.decodeManifestBody(raw)
                            val entry = com.monsterrom.updater.data.RomUpdateInfo.findInstalledEntry(body, shortVersion)
                                ?: com.monsterrom.updater.data.RomUpdateInfo.findInstalledEntry(body, installedVersion)
                            if (entry != null && entry.changelogMd.isNotBlank()) {
                                matchedChangelog = entry.changelogMd.trim()
                                matchedSize = entry.fileSize.trim()
                                break
                            }
                        }
                    } catch (_: Exception) {
                    } finally {
                        conn.disconnect()
                    }
                }
                if (matchedChangelog.isNotBlank()) {
                    prefs.lastInstalledLatest = currentBuild
                    prefs.lastInstalledChangelog = matchedChangelog
                    if (matchedSize.isNotBlank()) prefs.lastInstalledSize = matchedSize
                    runOnUiThread {
                        if (!isFinishing && !isDestroyed) {
                            binding.tvLastUpdateChangelog.text = matchedChangelog
                            if (matchedSize.isNotBlank()) {
                                updateSubtitleWithTime(prefs.lastInstalledTimeMs.takeIf { it >= Build.TIME } ?: installTimeMs, matchedSize)
                            }
                        }
                    }
                }
            }.start()
        }

        binding.tvLastUpdateMeta.text = buildString {
            append("• ").appendLine(getString(R.string.sw_info_current, "OneROM $shortVersion"))
            if (baseVersion.isNotBlank()) {
                append("• ").appendLine("Base: $baseVersion")
            }
            append("• ").appendLine(getString(R.string.sw_info_android, Build.VERSION.RELEASE))
            val spl = Build.VERSION.SECURITY_PATCH
            if (spl.isNotBlank()) {
                append("• ").appendLine(getString(R.string.sw_info_patch, spl))
            }
            append("• ").append(getString(R.string.sw_info_build_date, buildDate))
            if (savedSize.isNotBlank()) {
                appendLine()
                append("• ").append(getString(R.string.label_size, savedSize))
            }
        }

        binding.btnRedownloadLast.setOnClickListener {
            redownloadLastUpdate(prefs, shortVersion, installedVersion)
        }
    }

    private fun redownloadLastUpdate(
        prefs: PrefManager,
        shortVersion: String,
        installedVersion: String,
    ) {
        if (prefs.wifiOnly && !SystemUtils.isWifiConnected(this)) {
            Toast.makeText(this, R.string.wifi_blocked_msg, Toast.LENGTH_LONG).show()
            return
        }
        binding.btnRedownloadLast.isEnabled = false
        binding.btnRedownloadLast.text = "Checking server…"

        val device = SystemUtils.getDeviceCodename()
        Thread {
            val urls = listOf(
                prefs.resolvePreReleaseJsonUrl(device),
                prefs.resolveReleaseJsonUrl(device),
            )
            var matched: RomUpdateInfo? = null
            for (u in urls) {
                val conn = runCatching { SystemUtils.openHttpConnectionWithRedirects(u, 10_000, 10_000) }.getOrNull() ?: continue
                try {
                    if (conn.responseCode in 200..299) {
                        val raw = conn.inputStream.bufferedReader().use { it.readText() }
                        val body = prefs.decodeManifestBody(raw)
                        val entry = RomUpdateInfo.findInstalledEntry(body, shortVersion)
                            ?: RomUpdateInfo.findInstalledEntry(body, installedVersion)
                        if (entry != null) {
                            matched = entry
                            if (entry.downloadUrl.isNotBlank()) break
                        }
                    }
                } catch (_: Exception) {
                } finally {
                    conn.disconnect()
                }
            }

            var targetUrl = matched?.downloadUrl.orEmpty().trim()
            var targetSha = matched?.sha256.orEmpty().trim()
            var exists = if (targetUrl.isNotBlank()) checkUrlExists(targetUrl) else false
            if (!exists && matched != null && matched.deltas.isNotEmpty()) {
                val targetVer = matched.targetVersion.ifBlank { matched.romVersion }.ifBlank { shortVersion }
                val delta = matched.deltas.lastOrNull { it.toVersion.equals(targetVer, ignoreCase = true) }
                    ?: matched.deltas.last()
                if (delta.downloadUrl.isNotBlank() && checkUrlExists(delta.downloadUrl)) {
                    targetUrl = delta.downloadUrl
                    targetSha = delta.sha256
                    exists = true
                }
            }

            runOnUiThread {
                if (isFinishing || isDestroyed) return@runOnUiThread
                binding.btnRedownloadLast.isEnabled = true
                binding.btnRedownloadLast.text = "Redownload and install"

                if (matched == null || targetUrl.isBlank() || !exists) {
                    AlertDialog.Builder(this)
                        .setTitle("Update unavailable")
                        .setMessage("This update is no longer available on the server and cannot be redownloaded.")
                        .setPositiveButton(android.R.string.ok, null)
                        .show()
                    return@runOnUiThread
                }

                val versionLabel = matched.targetVersion.ifBlank { matched.romVersion }.ifBlank { shortVersion }
                val pending = matched.copy(
                    romVersion = versionLabel,
                    targetVersion = versionLabel,
                    downloadUrl = targetUrl,
                    sha256 = targetSha,
                )
                prefs.savePendingUpdateInfo(pending)
                OtaDownloadService.start(this, targetUrl, versionLabel, targetSha)
                Toast.makeText(this, "Downloading OneROM $versionLabel…", Toast.LENGTH_SHORT).show()
                startActivity(
                    Intent(this, MainActivity::class.java).apply {
                        addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP or Intent.FLAG_ACTIVITY_SINGLE_TOP)
                        putExtra(MainActivity.EXTRA_SHOW_PENDING_UPDATE, true)
                    }
                )
            }
        }.start()
    }

    private fun checkUrlExists(urlStr: String): Boolean {
        var current = urlStr
        repeat(6) {
            val conn = runCatching {
                (URL(current).openConnection() as HttpURLConnection).apply {
                    instanceFollowRedirects = false
                    requestMethod = "HEAD"
                    connectTimeout = 8_000
                    readTimeout = 8_000
                    setRequestProperty("User-Agent", "OneROMUpdater/1.0")
                }
            }.getOrNull() ?: return false
            try {
                val code = conn.responseCode
                if (code in 300..399) {
                    val loc = conn.getHeaderField("Location") ?: return false
                    current = URL(URL(current), loc).toString()
                } else if (code in 200..299 || code == 206) {
                    return true
                } else if (code == 405 || code == 403) {
                    // Some servers disallow HEAD; retry with a 1-byte Range GET.
                    conn.disconnect()
                    val getConn = runCatching {
                        SystemUtils.openHttpConnectionWithRedirects(current, 8_000, 8_000).apply {
                            setRequestProperty("Range", "bytes=0-0")
                        }
                    }.getOrNull() ?: return false
                    return try {
                        getConn.responseCode in 200..299 || getConn.responseCode == 206
                    } finally {
                        getConn.disconnect()
                    }
                } else {
                    return false
                }
            } catch (_: Exception) {
                return false
            } finally {
                conn.disconnect()
            }
        }
        return false
    }

    override fun onConfigurationChanged(newConfig: Configuration) {
        super.onConfigurationChanged(newConfig)
        applyFullscreenIfNeeded()
        applyHeroOrientation()
        setupFloatingToolbar()
        ViewCompat.requestApplyInsets(binding.lastUpdateRoot)
    }

    private fun updateSubtitleWithTime(installTimeMs: Long, savedSize: String) {
        val installDateTime = java.text.DateFormat.getDateTimeInstance(
            java.text.DateFormat.MEDIUM,
            java.text.DateFormat.SHORT,
            java.util.Locale.getDefault()
        ).format(java.util.Date(installTimeMs))
        binding.tvLastUpdateSubtitle.text = if (savedSize.isNotBlank()) {
            "$installDateTime • $savedSize"
        } else {
            installDateTime
        }
    }

    private fun resolveInstallTimeMs(prefs: PrefManager, installedVersion: String): Long {
        if (prefs.lastInstalledTimeMs >= Build.TIME && prefs.lastInstalledTimeVersion == installedVersion) {
            return prefs.lastInstalledTimeMs
        }
        val triggerTime = prefs.lastInstallTriggerTimeMs
        val triggerFrom = prefs.lastInstallTriggerFromVersion
        if (triggerTime >= Build.TIME && triggerFrom != null && triggerFrom != installedVersion) {
            prefs.lastInstalledTimeMs = triggerTime
            prefs.lastInstalledTimeVersion = installedVersion
            return triggerTime
        }
        return try {
            maxOf(packageManager.getPackageInfo(packageName, 0).firstInstallTime, Build.TIME)
        } catch (_: Exception) {
            Build.TIME
        }
    }

    private fun setupFloatingToolbar() {
        binding.floatingToolbar.showFloatingItemBackground(true, false)
        binding.floatingToolbar.post {
            binding.floatingToolbar.showFloatingItemBackground(true, false)
            binding.floatingToolbar.startFloatingItemBackgroundRectAnimation(false)
        }
    }

    private fun applyHeroOrientation() {
        val cfg = resources.configuration
        val isLand = cfg.orientation == Configuration.ORIENTATION_LANDSCAPE
        val heroTopRes = if (isLand || cfg.screenWidthDp > cfg.screenHeightDp * 0.5) {
            R.drawable.software_update_image_wide_minor
        } else {
            R.drawable.software_update_image_square_minor
        }
        binding.heroImageTop.setImageResource(heroTopRes)
        val isNight = (cfg.uiMode and Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES
        if (isNight) {
            binding.heroImageTop.setColorFilter(0x26000000)
        } else {
            binding.heroImageTop.clearColorFilter()
        }
        binding.heroCardLeft.visibility = if (isLand) View.VISIBLE else View.GONE
        binding.heroImageTopContainer.visibility = if (isLand) View.GONE else View.VISIBLE
        binding.gradationView.visibility = if (isLand) View.GONE else View.VISIBLE
        WindowCompat.getInsetsController(window, window.decorView).isAppearanceLightStatusBars =
            if (!isLand) false else !isNight
        val lp = binding.lastUpdateScroll.layoutParams as LinearLayout.LayoutParams
        lp.weight = if (isLand) 0.7f else 1.0f
        binding.lastUpdateScroll.layoutParams = lp
    }

    private fun applyFullscreenIfNeeded() {
        val controller = WindowCompat.getInsetsController(window, window.decorView)
        controller.systemBarsBehavior = WindowInsetsControllerCompat.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE
        val cfg = resources.configuration
        if (!isInMultiWindowMode && cfg.smallestScreenWidthDp < 523 && cfg.orientation == Configuration.ORIENTATION_LANDSCAPE) {
            controller.hide(WindowInsetsCompat.Type.statusBars())
        } else {
            controller.show(WindowInsetsCompat.Type.statusBars())
        }
    }

    override fun onSupportNavigateUp(): Boolean {
        finish()
        return true
    }
}
