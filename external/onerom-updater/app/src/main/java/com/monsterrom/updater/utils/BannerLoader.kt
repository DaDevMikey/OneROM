package com.monsterrom.updater.utils

import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.util.LruCache
import android.widget.ImageView
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import java.io.File
import java.net.HttpURLConnection
import java.net.URL
import java.security.MessageDigest

object BannerLoader {
    private val memoryCache = object : LruCache<String, Bitmap>(8 * 1024 * 1024) {
        override fun sizeOf(key: String, value: Bitmap): Int = value.byteCount
    }

    private fun cacheKey(url: String): String {
        val digest = MessageDigest.getInstance("SHA-256").digest(url.toByteArray(Charsets.UTF_8))
        return digest.joinToString("") { "%02x".format(it) }
    }

    fun getCached(context: Context, rawUrl: String): Bitmap? {
        val url = rawUrl.trim()
        if (url.isEmpty() || (!url.startsWith("https://") && !url.startsWith("http://"))) {
            return null
        }
        val key = cacheKey(url)
        memoryCache.get(key)?.let { return it }
        val file = File(File(context.cacheDir, "banners"), "$key.img")
        if (file.exists() && file.length() > 0L) {
            return BitmapFactory.decodeFile(file.absolutePath)?.also { bmp ->
                memoryCache.put(key, bmp)
            }
        }
        return null
    }

    suspend fun loadBitmap(context: Context, rawUrl: String): Bitmap? = withContext(Dispatchers.IO) {
        val url = rawUrl.trim()
        if (url.isEmpty() || (!url.startsWith("https://") && !url.startsWith("http://"))) {
            return@withContext null
        }
        val key = cacheKey(url)
        memoryCache.get(key)?.let { return@withContext it }

        val dir = File(context.cacheDir, "banners").apply { mkdirs() }
        val file = File(dir, "$key.img")

        if (file.exists() && file.length() > 0L) {
            BitmapFactory.decodeFile(file.absolutePath)?.let { bmp ->
                memoryCache.put(key, bmp)
                return@withContext bmp
            }
        }

        var conn: HttpURLConnection? = null
        try {
            conn = (URL(url).openConnection() as HttpURLConnection).apply {
                connectTimeout = 8000
                readTimeout = 10000
                instanceFollowRedirects = true
                setRequestProperty("User-Agent", "OneROM-Updater")
            }
            if (conn.responseCode !in 200..299) {
                return@withContext null
            }
            val bytes = conn.inputStream.use { it.readBytes() }
            if (bytes.isEmpty()) return@withContext null
            val bmp = BitmapFactory.decodeByteArray(bytes, 0, bytes.size) ?: return@withContext null
            runCatching { file.writeBytes(bytes) }
            memoryCache.put(key, bmp)
            bmp
        } catch (_: Exception) {
            null
        } finally {
            conn?.disconnect()
        }
    }

    fun applyBitmap(bitmap: Bitmap, top: ImageView, left: ImageView?) {
        top.setImageBitmap(bitmap)
        top.clearColorFilter()
        left?.setImageBitmap(bitmap)
        left?.clearColorFilter()
    }
}
