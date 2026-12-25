package com.monsterrom.updater.ui

import android.content.Intent
import android.content.pm.ApplicationInfo
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Path
import android.graphics.drawable.BitmapDrawable
import android.graphics.drawable.Drawable
import android.net.Uri
import android.os.Bundle
import android.provider.Settings
import android.view.Menu
import android.view.MenuItem
import android.view.View
import android.view.ViewGroup
import android.widget.Toast
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.FileProvider
import androidx.core.view.ViewCompat
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import com.monsterrom.updater.BuildConfig
import com.monsterrom.updater.R
import com.monsterrom.updater.data.AppUpdateInfo
import com.monsterrom.updater.data.PrefManager
import com.monsterrom.updater.databinding.ActivityAboutBinding
import com.monsterrom.updater.utils.RootUtils
import com.monsterrom.updater.utils.SystemUtils
import java.io.File
import java.io.FileOutputStream

class AboutActivity : AppCompatActivity() {

    private lateinit var binding: ActivityAboutBinding
    private var versionTapCount = 0
    private var activeToast: Toast? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityAboutBinding.inflate(layoutInflater)
        WindowCompat.setDecorFitsSystemWindows(window, false)
        setContentView(binding.root)

        ViewCompat.setOnApplyWindowInsetsListener(binding.aboutCoordinator) { _, insets ->
            val bars = insets.getInsets(WindowInsetsCompat.Type.systemBars() or WindowInsetsCompat.Type.displayCutout())
            (binding.floatingToolbar.layoutParams as? ViewGroup.MarginLayoutParams)?.let {
                it.topMargin = bars.top
                it.leftMargin = bars.left
                it.rightMargin = bars.right
                binding.floatingToolbar.layoutParams = it
            }
            binding.aboutScroll.setPadding(bars.left, bars.top, bars.right, bars.bottom)
            insets
        }

        setSupportActionBar(binding.toolbar)
        binding.toolbar.background = null
        supportActionBar?.apply {
            setDisplayHomeAsUpEnabled(true)
            setDisplayShowTitleEnabled(false)
        }

        binding.floatingToolbar.showFloatingItemBackground(true, false)
        binding.floatingToolbar.post {
            binding.floatingToolbar.showFloatingItemBackground(true, false)
            binding.floatingToolbar.startFloatingItemBackgroundRectAnimation(false)
        }
        binding.floatingToolbar.setNestedScrollView(binding.aboutScroll)

        val iconSizePx = (72f * resources.displayMetrics.density).toInt()
        binding.aboutAppIcon.setImageDrawable(loadOneUiSquircleIcon(iconSizePx))
        binding.aboutAppVersion.text = getString(R.string.about_version_format, BuildConfig.VERSION_NAME)

        val prefs = PrefManager(this)
        binding.aboutAppVersion.setOnClickListener {
            if (prefs.debugUnlocked) {
                showToast(getString(R.string.debug_already_unlocked))
                return@setOnClickListener
            }
            versionTapCount++
            if (versionTapCount >= 7) {
                prefs.debugUnlocked = true
                showToast(getString(R.string.debug_unlocked))
            } else if (versionTapCount >= 3) {
                val remaining = 7 - versionTapCount
                showToast(getString(R.string.debug_steps_remaining, remaining))
            }
        }

        binding.aboutBtnCheckUpdate.setOnClickListener {
            checkForAppUpdate()
        }
    }

    private fun checkForAppUpdate() {
        binding.aboutBtnCheckUpdate.isEnabled = false
        binding.aboutUpdateStatus.visibility = View.VISIBLE
        binding.aboutUpdateStatus.text = getString(R.string.status_checking)
        Thread {
            var info: AppUpdateInfo? = null
            var errorMsg: String? = null
            val url = "${PrefManager.DEFAULT_APP_UPDATE_URL}?t=${System.currentTimeMillis()}"
            var conn: java.net.HttpURLConnection? = null
            try {
                conn = SystemUtils.openHttpConnectionWithRedirects(url, 10_000, 10_000)
                if (conn.responseCode in 200..299) {
                    val body = conn.inputStream.bufferedReader().use { it.readText() }
                    val parsed = AppUpdateInfo.fromJson(body)
                    if (parsed.versionCode > BuildConfig.VERSION_CODE && parsed.downloadUrl.isNotBlank()) {
                        info = parsed
                    }
                } else if (conn.responseCode == 404) {
                    errorMsg = "Latest version installed"
                } else {
                    errorMsg = "HTTP ${conn.responseCode}"
                }
            } catch (e: Exception) {
                errorMsg = e.message ?: "Check failed"
            } finally {
                conn?.disconnect()
            }
            runOnUiThread {
                if (isFinishing || isDestroyed) return@runOnUiThread
                binding.aboutBtnCheckUpdate.isEnabled = true
                if (info != null) {
                    binding.aboutUpdateStatus.text = getString(R.string.app_update_title, info.versionName)
                    AlertDialog.Builder(this)
                        .setTitle(getString(R.string.app_update_title, info.versionName))
                        .setMessage(info.changelog.ifBlank { getString(R.string.app_update_message) })
                        .setPositiveButton(R.string.app_update_btn_update) { _, _ -> downloadAndInstallAppUpdate(info) }
                        .setNegativeButton(R.string.btn_later, null)
                        .show()
                } else {
                    binding.aboutUpdateStatus.text = errorMsg ?: "Latest version installed"
                }
            }
        }.start()
    }

    private fun downloadAndInstallAppUpdate(info: AppUpdateInfo) {
        binding.aboutBtnCheckUpdate.isEnabled = false
        binding.aboutUpdateStatus.text = getString(R.string.app_update_downloading)
        Thread {
            var conn: java.net.HttpURLConnection? = null
            try {
                val dir = File(cacheDir, "app_updates").apply { mkdirs() }
                val apkFile = File(dir, "OneROMUpdater.apk")
                conn = SystemUtils.openHttpConnectionWithRedirects(info.downloadUrl, 15_000, 30_000)
                if (conn.responseCode !in 200..299) {
                    throw IllegalStateException("HTTP ${conn.responseCode}")
                }
                conn.inputStream.use { input ->
                    FileOutputStream(apkFile).use { output -> input.copyTo(output, 65_536) }
                }
                runOnUiThread {
                    if (isFinishing || isDestroyed) return@runOnUiThread
                    binding.aboutUpdateStatus.text = getString(R.string.app_update_installing)
                    val ok = RootUtils.installApkViaRoot(
                        apkFile.absolutePath,
                        "$packageName/${MainActivity::class.java.name}",
                    )
                    if (!ok) {
                        if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.O &&
                            !packageManager.canRequestPackageInstalls()
                        ) {
                            showToast(getString(R.string.app_update_install_permission))
                            val permIntent = Intent(
                                Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                                Uri.fromParts("package", packageName, null),
                            ).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                            runCatching { startActivity(permIntent) }
                        } else {
                            val uri = FileProvider.getUriForFile(this, "$packageName.fileprovider", apkFile)
                            val intent = Intent(Intent.ACTION_VIEW).apply {
                                setDataAndType(uri, "application/vnd.android.package-archive")
                                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_ACTIVITY_NEW_TASK)
                            }
                            runCatching { startActivity(intent) }
                        }
                    }
                    binding.aboutBtnCheckUpdate.isEnabled = true
                }
            } catch (e: Exception) {
                runOnUiThread {
                    if (isFinishing || isDestroyed) return@runOnUiThread
                    binding.aboutBtnCheckUpdate.isEnabled = true
                    binding.aboutUpdateStatus.text = getString(R.string.app_update_failed)
                }
            } finally {
                conn?.disconnect()
            }
        }.start()
    }

    override fun onCreateOptionsMenu(menu: Menu): Boolean {
        menuInflater.inflate(R.menu.menu_about, menu)
        return true
    }

    override fun onOptionsItemSelected(item: MenuItem): Boolean {
        if (item.itemId == R.id.action_app_info) {
            val intent = Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS).apply {
                data = Uri.fromParts("package", packageName, null)
            }
            startActivity(intent)
            return true
        }
        return super.onOptionsItemSelected(item)
    }

    override fun onSupportNavigateUp(): Boolean {
        finish()
        return true
    }

    private fun showToast(message: String) {
        activeToast?.cancel()
        activeToast = Toast.makeText(this, message, Toast.LENGTH_SHORT).also { it.show() }
    }

    private fun loadOneUiSquircleIcon(sizePx: Int): Drawable {
        try {
            val method = PackageManager::class.java.getMethod(
                "semGetApplicationIconForIconTray",
                ApplicationInfo::class.java,
                Int::class.javaPrimitiveType,
            )
            val trayIcon = method.invoke(packageManager, applicationInfo, 1) as? Drawable
            if (trayIcon != null) {
                return trayIcon
            }
        } catch (_: Throwable) {
            // Fallback below on non-OneUI frameworks
        }

        val rawIcon = applicationInfo.loadIcon(packageManager)
        val bitmap = Bitmap.createBitmap(sizePx, sizePx, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)
        val s = sizePx.toFloat()
        val c = s * 0.12f
        val half = s * 0.5f
        val squirclePath = Path().apply {
            moveTo(half, 0f)
            cubicTo(c, 0f, 0f, c, 0f, half)
            cubicTo(0f, s - c, c, s, half, s)
            cubicTo(s - c, s, s, s - c, s, half)
            cubicTo(s, c, s - c, 0f, half, 0f)
            close()
        }
        canvas.clipPath(squirclePath)
        rawIcon.setBounds(0, 0, sizePx, sizePx)
        rawIcon.draw(canvas)
        return BitmapDrawable(resources, bitmap)
    }
}
