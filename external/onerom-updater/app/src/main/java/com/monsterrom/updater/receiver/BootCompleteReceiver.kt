package com.monsterrom.updater.receiver

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import androidx.core.app.NotificationCompat
import com.monsterrom.updater.R
import com.monsterrom.updater.data.PrefManager
import com.monsterrom.updater.ui.LastUpdateActivity
import com.monsterrom.updater.ui.PostUpdateDialogActivity
import com.monsterrom.updater.utils.RootUtils
import com.monsterrom.updater.utils.SystemUtils
import java.io.File

class BootCompleteReceiver : BroadcastReceiver() {

    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != Intent.ACTION_BOOT_COMPLETED) return

        val pendingResult = goAsync()
        Thread {
            try {
                // Always clean up any temporary OTA-only TWRP theme so manual recovery boots stay stock
                runCatching { File("/sdcard/TWRP/theme/ui.zip").delete() }
                runCatching { File("/data/media/0/TWRP/theme/ui.zip").delete() }

                val flagContent = readAndDeleteStatusFlag() ?: return@Thread
                if (!flagContent.contains("status=success", ignoreCase = true)) return@Thread

                val parsedVersion = flagContent.lineSequence()
                    .firstOrNull { it.startsWith("version=", ignoreCase = true) }
                    ?.substringAfter("=")
                    ?.trim()
                    ?.takeIf { it.isNotBlank() }
                    ?: SystemUtils.getShortVersion()

                // Persist exact installed build/patch version on /data so Last update and OTA checks
                // stay accurate even for small patches that do not modify read-only /system/build.prop.
                val prefs = PrefManager(context)
                val existingPatch = prefs.lastInstalledPatchVersion?.trim().orEmpty()
                if (existingPatch.isBlank() ||
                    com.monsterrom.updater.data.RomUpdateInfo.compareFullVersions(parsedVersion, existingPatch) >= 0
                ) {
                    if (!parsedVersion.equals(existingPatch, ignoreCase = true)) {
                        prefs.lastInstalledChangelog = null
                        prefs.lastInstalledSize = null
                    }
                    prefs.lastInstalledPatchVersion = parsedVersion
                    prefs.lastInstalledPatchTimeMs = System.currentTimeMillis()
                    prefs.lastInstalledTimeMs = System.currentTimeMillis()
                    prefs.lastInstalledTimeVersion = parsedVersion
                }

                // Clear any stale OTA update badge/state left from pre-reboot
                prefs.downloadedZipPath = null
                prefs.downloadedVersion = null
                prefs.downloadedFromBuild = null
                SystemUtils.syncOtaBadge(context, "none", "")

                showPostUpdateNotification(context, parsedVersion)

                // Launch clean English confirmation dialog Activity if allowed by the OS
                runCatching {
                    context.startActivity(
                        Intent(context, PostUpdateDialogActivity::class.java).apply {
                            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
                            putExtra(PostUpdateDialogActivity.EXTRA_VERSION, parsedVersion)
                        }
                    )
                }
            } finally {
                pendingResult.finish()
            }
        }.start()
    }

    private fun readAndDeleteStatusFlag(): String? {
        for (path in FLAG_PATHS) {
            val file = File(path)
            if (file.exists() && file.canRead()) {
                val content = runCatching { file.readText() }.getOrNull()
                runCatching { file.delete() }
                if (!content.isNullOrBlank()) return content
            }
        }
        // Fallback via root since /cache may not be readable by app UID on all builds
        val rootContent = RootUtils.runRootCommandWithOutput(
            "for f in /cache/onerom_status.flag /data/cache/onerom_status.flag; do " +
                "if [ -f \"\$f\" ]; then cat \"\$f\"; rm -f \"\$f\"; break; fi; done"
        )
        return rootContent?.takeIf { it.isNotBlank() }
    }

    private fun showPostUpdateNotification(context: Context, version: String) {
        val nm = context.getSystemService(NotificationManager::class.java) ?: return
        if (nm.getNotificationChannel(CHANNEL_ID) == null) {
            nm.createNotificationChannel(
                NotificationChannel(
                    CHANNEL_ID,
                    "Software update status",
                    NotificationManager.IMPORTANCE_HIGH,
                ).apply {
                    description = "Notifications shown after a OneROM update finishes installing"
                }
            )
        }

        val changelogIntent = Intent(context, LastUpdateActivity::class.java).apply {
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
        }
        val pi = PendingIntent.getActivity(
            context,
            NOTIF_ID,
            changelogIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        val notification = NotificationCompat.Builder(context, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_launcher_monster)
            .setContentTitle("OneROM Zeta 9.5 updated")
            .setContentText("Successfully updated to $version. Tap to view the changelog.")
            .setPriority(NotificationCompat.PRIORITY_HIGH)
            .setAutoCancel(true)
            .setContentIntent(pi)
            .addAction(0, "View changelog", pi)
            .build()

        runCatching { nm.notify(NOTIF_ID, notification) }
    }

    companion object {
        private const val CHANNEL_ID = "onerom_post_update"
        private const val NOTIF_ID = 9504
        private val FLAG_PATHS = listOf(
            "/cache/onerom_status.flag",
            "/data/cache/onerom_status.flag",
        )
    }
}
