package com.monsterrom.updater.data

import android.net.Uri
import com.monsterrom.updater.BuildConfig
import java.text.SimpleDateFormat
import java.util.Locale
import java.util.TimeZone
import org.json.JSONArray
import org.json.JSONObject

data class DeltaStep(
    val fromVersion: String,
    val toVersion: String,
    val downloadUrl: String,
    val zipName: String = "",
    val fileSize: String = "",
    val sha256: String = "",
) {
    fun toJson(): JSONObject = JSONObject().apply {
        put("from_version", fromVersion)
        put("to_version", toVersion)
        put("download_url", downloadUrl)
        put("zip_name", zipName)
        put("file_size", fileSize)
        put("sha256", sha256)
    }

    companion object {
        fun fromJson(obj: JSONObject): DeltaStep? {
            val from = obj.optString("from_version", "").trim()
            val to = obj.optString("to_version", "").trim()
            val url = obj.optString("download_url", "").trim()
            if (from.isBlank() || to.isBlank() || url.isBlank()) return null
            val explicitZip = obj.optString("zip_name", "").trim()
            val zip = if (explicitZip.isNotBlank()) explicitZip else {
                val segs = runCatching { Uri.parse(url).pathSegments }.getOrNull().orEmpty()
                segs.lastOrNull { it.endsWith(".zip", ignoreCase = true) }.orEmpty()
            }
            return DeltaStep(
                fromVersion = from,
                toVersion = to,
                downloadUrl = url,
                zipName = zip,
                fileSize = obj.optString("file_size", "").trim(),
                sha256 = obj.optString("sha256", "").trim(),
            )
        }
    }
}

data class RomUpdateInfo(
    val romName: String,
    val romDevice: String,
    val romVersion: String,
    val romLatest: Long,
    val bannerImg: String,
    val changelogMd: String,
    val downloadUrl: String,
    val fileSize: String,
    val sha256: String,
    val romDate: String,
    val zipName: String = "",
    val sourceVersion: String = "",
    val targetVersion: String = "",
    val channel: String = "",
    val minRomVersion: String = "",
    val minAppVersionCode: Int = 0,
    val androidVersion: String = "",
    val deltas: List<DeltaStep> = emptyList(),
) {
    fun findDeltaChain(fromVersion: String, toVersion: String = targetVersion.ifBlank { romVersion }): List<DeltaStep> {
        val start = fromVersion.trim()
        val goal = toVersion.trim()
        if (start.isBlank() || goal.isBlank() || start == goal || deltas.isEmpty()) return emptyList()
        val byFrom = deltas.groupBy { it.fromVersion.trim() }
        val queue = ArrayDeque<Pair<String, List<DeltaStep>>>()
        val visited = mutableSetOf(start)
        queue.add(start to emptyList())
        while (queue.isNotEmpty()) {
            val (cur, path) = queue.removeFirst()
            for (step in byFrom[cur].orEmpty()) {
                val next = step.toVersion.trim()
                if (next == goal) return path + step
                if (visited.add(next)) {
                    queue.add(next to (path + step))
                }
            }
        }
        return emptyList()
    }
    fun detectedChannelLabel(): String {
        val ch = channel.trim().lowercase(Locale.US)
        val ver = (targetVersion.ifBlank { romVersion }).lowercase(Locale.US)
        return when {
            ch == "public_test" || ch == "public-test" || "public" in ch || "beta" in ver -> "Public Test"
            ch == "staging" || ch == "test" || ch == "pre_release" || Regex("""-r\d+""").containsMatchIn(ver) || "test" in ver || "staging" in ver -> "Staging"
            else -> "Release"
        }
    }

    fun isTestBuild(): Boolean = detectedChannelLabel() != "Release"

    companion object {
        private fun extractZipName(obj: JSONObject, downloadUrl: String): String {
            val explicit = obj.optString("zip_name", "").trim()
            if (explicit.isNotBlank()) return explicit
            if (downloadUrl.isBlank()) return ""
            val segs = runCatching { Uri.parse(downloadUrl).pathSegments }.getOrNull().orEmpty()
            return segs.lastOrNull { it.endsWith(".zip", ignoreCase = true) }.orEmpty()
        }

        private fun parseItem(obj: JSONObject, root: JSONObject): RomUpdateInfo {
            val downloadUrl = obj.optString("download_url", "")
            val zipName = extractZipName(obj, downloadUrl)
            val explicitSource = obj.optString("source_version", "").trim()
            val explicitTarget = obj.optString("target_version", "").trim()
            val romVersion = obj.optString("rom_version", "").ifBlank { explicitTarget }
            return RomUpdateInfo(
                romName = obj.optString("rom_name", root.optString("rom_name", "OneROM")),
                romDevice = obj.optString("rom_device", root.optString("rom_device", "")),
                romVersion = romVersion,
                romLatest = obj.optLong("rom_latest", root.optLong("rom_latest", 0L)),
                bannerImg = obj.optString("banner_img", root.optString("banner_img", "")),
                changelogMd = obj.optString("changelog_md", ""),
                downloadUrl = downloadUrl,
                fileSize = obj.optString("file_size", ""),
                sha256 = obj.optString("sha256", "").trim(),
                romDate = obj.optString("rom_date", ""),
                zipName = zipName,
                sourceVersion = explicitSource,
                targetVersion = explicitTarget,
                channel = obj.optString("channel", "").trim(),
                minRomVersion = obj.optString("min_rom_version", "").trim(),
                minAppVersionCode = obj.optInt("min_app_version_code", 0),
                androidVersion = obj.optString("android_version", root.optString("android_version", "")).trim(),
                deltas = parseDeltasArray(obj.optJSONArray("deltas")),
            )
        }

        fun parseDeltasArray(arr: JSONArray?): List<DeltaStep> {
            if (arr == null || arr.length() == 0) return emptyList()
            val out = ArrayList<DeltaStep>(arr.length())
            for (i in 0 until arr.length()) {
                val item = arr.optJSONObject(i) ?: continue
                DeltaStep.fromJson(item)?.let { out.add(it) }
            }
            return out
        }

        fun parseDeltasJson(raw: String): List<DeltaStep> {
            if (raw.isBlank()) return emptyList()
            return runCatching { parseDeltasArray(JSONArray(raw)) }.getOrDefault(emptyList())
        }

        fun deltasToJsonString(deltas: List<DeltaStep>): String {
            if (deltas.isEmpty()) return ""
            val arr = JSONArray()
            deltas.forEach { arr.put(it.toJson()) }
            return arr.toString()
        }

        fun parseAll(raw: String): List<RomUpdateInfo> {
            val root = JSONObject(raw)
            val arr = root.optJSONArray("updates")
            if (arr != null) {
                val list = ArrayList<RomUpdateInfo>(arr.length())
                for (i in 0 until arr.length()) {
                    val item = arr.optJSONObject(i) ?: continue
                    list.add(parseItem(item, root))
                }
                return list
            }
            return listOf(parseItem(root, root))
        }

        fun findMatchingUpdate(
            raw: String,
            currentVersion: String,
            appVersionCode: Int = BuildConfig.VERSION_CODE,
        ): RomUpdateInfo? {
            val cur = currentVersion.trim()
            if (cur.isBlank()) return null
            val all = parseAll(raw)
            if (all.isEmpty()) return null

            // Filter out updates whose minimum ROM version or app versionCode is not yet met,
            // so users on older ROMs can still be served a prerequisite base build (e.g. r4 before r5).
            val eligible = all.filter { info ->
                val appOk = info.minAppVersionCode <= 0 || appVersionCode >= info.minAppVersionCode
                val romOk = info.minRomVersion.isBlank() || compareFullVersions(cur, info.minRomVersion) >= 0
                appOk && romOk
            }
            if (eligible.isEmpty()) return null

            // Select the single newest eligible entry by version (including -rN revision), then build date.
            val latest = eligible.reduce { best, candidate ->
                pickNewerUpdate(best, candidate) ?: best
            }

            // Never fall back to older entries when the latest entry has no download URL.
            if (latest.downloadUrl.isBlank()) return null

            val latestVer = latest.targetVersion.ifBlank { latest.romVersion }.trim()
            if (latestVer.isBlank()) return null

            // Only offer an update if the latest entry is strictly newer than the installed version.
            val cmp = compareFullVersions(latestVer, cur)
            if (cmp <= 0) return null

            return latest.copy(
                sourceVersion = cur,
                targetVersion = latestVer,
                romVersion = latestVer,
            )
        }


        private fun parseNumericVersion(version: String): List<Int> {
            val base = version.trim().substringBefore("-").trim()
            if (base.isBlank()) return emptyList()
            return base.split(".").map { it.trim().toIntOrNull() ?: 0 }
        }

        private fun parseRevisionAndStage(version: String): Pair<Long, Long> {
            val m = Regex("""-r(\d+)(?:s(\d+))?""", RegexOption.IGNORE_CASE).find(version.trim())
                ?: return 0L to Long.MAX_VALUE
            val rev = m.groupValues[1].toLongOrNull() ?: 0L
            val stage = m.groupValues.getOrNull(2)?.takeIf { it.isNotBlank() }?.toLongOrNull() ?: Long.MAX_VALUE
            return rev to stage
        }

        private fun compareVersionLists(a: List<Int>, b: List<Int>): Int {
            val maxLen = maxOf(a.size, b.size)
            for (i in 0 until maxLen) {
                val va = a.getOrElse(i) { 0 }
                val vb = b.getOrElse(i) { 0 }
                if (va != vb) return va.compareTo(vb)
            }
            return 0
        }

        fun compareFullVersions(a: String, b: String): Int {
            val baseCmp = compareVersionLists(parseNumericVersion(a), parseNumericVersion(b))
            if (baseCmp != 0) return baseCmp
            val (revA, stageA) = parseRevisionAndStage(a)
            val (revB, stageB) = parseRevisionAndStage(b)
            val revCmp = revA.compareTo(revB)
            if (revCmp != 0) return revCmp
            return stageA.compareTo(stageB)
        }

        private fun parseRomDateMillis(dateStr: String): Long {
            val trimmed = dateStr.trim()
            if (trimmed.isBlank()) return 0L
            return runCatching {
                val fmt = SimpleDateFormat("MMMM d, yyyy", Locale.US).apply {
                    timeZone = TimeZone.getTimeZone("UTC")
                }
                fmt.parse(trimmed)?.time ?: 0L
            }.getOrDefault(0L)
        }

        fun formatRomDateLocalized(dateStr: String): String {
            val millis = parseRomDateMillis(dateStr)
            if (millis <= 0L) return dateStr.trim()
            val out = java.text.DateFormat.getDateInstance(java.text.DateFormat.LONG, Locale.getDefault()).apply {
                timeZone = TimeZone.getTimeZone("UTC")
            }
            return out.format(java.util.Date(millis))
        }

        fun formatSizeInMb(bytes: Long): String {
            if (bytes <= 0L) return ""
            val mb = bytes / (1024.0 * 1024.0)
            return String.format(Locale.getDefault(), "%.2f MB", mb)
        }

        fun normalizeSizeToMb(sizeStr: String): String {
            val trimmed = sizeStr.trim()
            if (trimmed.isBlank()) return ""
            val m = Regex("""^([0-9]+(?:[.,][0-9]+)?)\s*(GB|GiB|MB|MiB|KB|KiB|B)$""", RegexOption.IGNORE_CASE)
                .matchEntire(trimmed) ?: return trimmed
            val num = m.groupValues[1].replace(',', '.').toDoubleOrNull() ?: return trimmed
            val unit = m.groupValues[2].uppercase(Locale.US)
            val mb = when (unit) {
                "GB" -> num * 1000.0
                "GIB" -> num * 1024.0
                "MB" -> num
                "MIB" -> num * (1024.0 * 1024.0 / 1_000_000.0)
                "KB" -> num / 1000.0
                "KIB" -> num * 1024.0 / 1_000_000.0
                "B" -> num / 1_000_000.0
                else -> return trimmed
            }
            return String.format(Locale.getDefault(), "%.2f MB", mb)
        }

        fun pickNewerUpdate(release: RomUpdateInfo?, preRelease: RomUpdateInfo?): RomUpdateInfo? {
            if (release == null) return preRelease
            if (preRelease == null) return release

            val verCmp = compareFullVersions(
                preRelease.targetVersion.ifBlank { preRelease.romVersion },
                release.targetVersion.ifBlank { release.romVersion },
            )
            if (verCmp != 0) return if (verCmp > 0) preRelease else release

            if (preRelease.romLatest > 0L && release.romLatest > 0L && preRelease.romLatest != release.romLatest) {
                return if (preRelease.romLatest > release.romLatest) preRelease else release
            }

            val preDate = parseRomDateMillis(preRelease.romDate)
            val relDate = parseRomDateMillis(release.romDate)
            if (preDate != relDate) {
                return if (preDate > relDate) preRelease else release
            }

            return preRelease
        }

        fun findInstalledEntry(raw: String, installedVersion: String): RomUpdateInfo? {
            val cur = installedVersion.trim()
            if (cur.isBlank()) return null
            return parseAll(raw).firstOrNull { info ->
                val z = info.zipName.trim()
                val target = info.targetVersion.ifBlank { info.romVersion }
                target.equals(cur, ignoreCase = true) ||
                    z.endsWith("-${cur}-sign.zip", ignoreCase = true) ||
                    z.endsWith("-${cur}.zip", ignoreCase = true)
            }
        }
    }
}
