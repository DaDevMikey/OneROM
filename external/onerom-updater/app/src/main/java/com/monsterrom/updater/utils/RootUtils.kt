package com.monsterrom.updater.utils

import java.io.BufferedWriter
import java.io.File
import java.io.FileInputStream
import java.io.OutputStreamWriter
import java.security.MessageDigest

object RootUtils {
    fun isRootAvailable(): Boolean {
        return runRootCommands(listOf("id"))
    }

    fun runRootCommands(commands: List<String>): Boolean {
        var proc: Process? = null
        return try {
            proc = Runtime.getRuntime().exec("su")
            BufferedWriter(OutputStreamWriter(proc.outputStream)).use { writer ->
                for (cmd in commands) {
                    writer.write(cmd)
                    writer.newLine()
                }
                writer.write("exit")
                writer.newLine()
                writer.flush()
            }
            proc.waitFor() == 0
        } catch (_: Exception) {
            false
        } finally {
            proc?.destroy()
        }
    }

    fun getLastRecoveryInstallTimeMs(): Long? {
        var proc: Process? = null
        return try {
            proc = Runtime.getRuntime().exec(arrayOf("su", "-c", "stat -c %Y /cache/recovery/last_install /cache/recovery/last_log /cache/recovery/last_log.gz /data/cache/recovery/last_install /data/cache/recovery/last_log /data/cache/recovery/last_log.gz 2>/dev/null | sort -nr | head -n1"))
            val out = proc.inputStream.bufferedReader().readText().trim()
            proc.waitFor()
            val sec = out.toLongOrNull() ?: return null
            if (sec > 1_000_000_000L) sec * 1000L else null
        } catch (_: Exception) {
            null
        } finally {
            proc?.destroy()
        }
    }

    fun installApkViaRoot(apkPath: String, launchComponent: String): Boolean {
        val escaped = apkPath.replace("\"", "\\\"")
        val tmp = "/data/local/tmp/OneROMUpdater_selfupdate.apk"
        val escapedComp = launchComponent.replace("\"", "\\\"")
        return runRootCommands(
            listOf(
                "cp \"$escaped\" \"$tmp\" && chmod 0644 \"$tmp\" && (pm install -r -d \"$tmp\" && rm -f \"$tmp\" \"$escaped\" && am start -n \"$escapedComp\") </dev/null >/dev/null 2>&1 &"
            )
        )
    }

    fun runRootCommandWithOutput(command: String): String? {
        var proc: Process? = null
        return try {
            proc = Runtime.getRuntime().exec(arrayOf("su", "-c", command))
            val out = proc.inputStream.bufferedReader().readText().trim()
            proc.waitFor()
            out.takeIf { it.isNotEmpty() }
        } catch (_: Exception) {
            null
        } finally {
            proc?.destroy()
        }
    }

    fun installOtaViaRecovery(zipPath: String, themeZipPath: String? = null): Boolean {
        return installOtasViaRecovery(listOf(zipPath), themeZipPath)
    }

    fun installOtasViaRecovery(zipPaths: List<String>, themeZipPath: String? = null): Boolean {
        val cleaned = zipPaths.map { it.trim() }.filter { it.isNotBlank() }
        if (cleaned.isEmpty()) return false
        val cmds = mutableListOf<String>()
        if (!themeZipPath.isNullOrBlank()) {
            val escapedTheme = themeZipPath.replace("\"", "\\\"")
            cmds.add("mkdir -p /sdcard/TWRP/theme /data/media/0/TWRP/theme")
            cmds.add("cp -f \"$escapedTheme\" /data/media/0/TWRP/theme/ui.zip && chmod 0644 /data/media/0/TWRP/theme/ui.zip")
        }
        cmds.addAll(
            listOf(
                "rm -f /cache/onerom_status.flag /data/cache/onerom_status.flag",
                "mkdir -p /cache/recovery",
                "echo \"set tw_screen_timeout_secs 0\" > /cache/recovery/openrecoveryscript",
                "echo \"set tw_no_screen_timeout 1\" >> /cache/recovery/openrecoveryscript",
            )
        )
        for (path in cleaned) {
            val escaped = path.replace("\"", "\\\"")
            cmds.add("echo \"install $escaped\" >> /cache/recovery/openrecoveryscript")
        }
        val firstEscaped = cleaned.first().replace("\"", "\\\"")
        cmds.addAll(
            listOf(
                "echo \"reboot\" >> /cache/recovery/openrecoveryscript",
                "chmod 0777 /cache/recovery/openrecoveryscript",
                "echo \"--update_package=$firstEscaped\" > /cache/recovery/command",
                "chmod 0777 /cache/recovery/command",
                "sync",
                "svc power reboot recovery || reboot recovery",
            )
        )
        return runRootCommands(cmds)
    }

    fun rebootToRecovery(): Boolean {
        return runRootCommands(
            listOf(
                "sync",
                "svc power reboot recovery || reboot recovery",
            )
        )
    }

    fun sha256(file: File): String {
        val digest = MessageDigest.getInstance("SHA-256")
        FileInputStream(file).use { fis ->
            val buf = ByteArray(65536)
            while (true) {
                val read = fis.read(buf)
                if (read <= 0) break
                digest.update(buf, 0, read)
            }
        }
        return digest.digest().joinToString("") { "%02x".format(it) }
    }
}
