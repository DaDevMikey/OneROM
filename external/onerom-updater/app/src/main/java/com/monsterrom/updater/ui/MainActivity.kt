package com.monsterrom.updater.ui

import android.Manifest
import android.animation.AnimatorSet
import android.animation.ObjectAnimator
import android.animation.ValueAnimator
import android.annotation.SuppressLint
import android.content.Intent
import android.content.res.Configuration
import android.content.pm.PackageManager
import android.net.ConnectivityManager
import android.net.Network
import android.net.NetworkCapabilities
import android.net.NetworkRequest
import android.net.Uri
import java.net.ConnectException
import java.net.SocketTimeoutException
import java.net.UnknownHostException
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.view.Menu
import android.view.MenuItem
import android.view.View
import android.view.animation.PathInterpolator
import android.widget.Toast
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.ContextCompat
import androidx.core.view.ViewCompat
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.WindowInsetsControllerCompat
import androidx.lifecycle.lifecycleScope
import com.monsterrom.updater.R
import java.security.MessageDigest
import com.monsterrom.updater.data.AppUpdateInfo
import com.monsterrom.updater.BuildConfig
import androidx.core.content.FileProvider
import android.provider.Settings
import android.text.InputType
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.TextView
import com.monsterrom.updater.data.ChannelCrypto
import com.monsterrom.updater.data.PrefManager
import com.monsterrom.updater.data.RomUpdateInfo
import com.monsterrom.updater.databinding.ActivityMainBinding
import com.monsterrom.updater.service.DownloadState
import com.monsterrom.updater.service.OtaDownloadService
import com.monsterrom.updater.service.UpdateCheckWorker
import com.monsterrom.updater.utils.BannerLoader
import com.monsterrom.updater.utils.RootUtils
import com.monsterrom.updater.utils.SystemUtils
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.io.File
import java.io.FileOutputStream
import java.net.HttpURLConnection
import java.net.URL

class MainActivity : AppCompatActivity() {

    private lateinit var binding: ActivityMainBinding
    private lateinit var prefs: PrefManager
    private var hasRoot = false
    private var rootPromptDismissed = false
    private var rootPromptDialog: AlertDialog? = null
    private var localUnlockTapCount = 0
    private var localUnlockLastTapMs = 0L
    private var uiTestJob: Job? = null
    private var activeUpdateInfo: RomUpdateInfo? = null
    private var offlineNetworkCallback: ConnectivityManager.NetworkCallback? = null

    private val notifPermLauncher = registerForActivityResult(
        ActivityResultContracts.RequestPermission()
    ) { }

    private val localZipPicker = registerForActivityResult(
        ActivityResultContracts.OpenDocument()
    ) { uri: Uri? ->
        if (uri != null) {
            importLocalZip(uri)
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        if (intent.getBooleanExtra(EXTRA_DEBUG_DOWNLOAD_UI_TEST, false)) {
            startDownloadUiTest()
        } else if (intent.getBooleanExtra(EXTRA_SHOW_PENDING_UPDATE, false)) {
            prefs.getPendingUpdateInfo()?.let { renderUpdateAvailable(it) }
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityMainBinding.inflate(layoutInflater)
        WindowCompat.setDecorFitsSystemWindows(window, false)
        setContentView(binding.root)
        applyFullscreenIfNeeded()
        ViewCompat.setOnApplyWindowInsetsListener(binding.rootContainer) { _, insets ->
            val bars = insets.getInsets(WindowInsetsCompat.Type.systemBars() or WindowInsetsCompat.Type.displayCutout())

            (binding.floatingToolbar.layoutParams as? android.view.ViewGroup.MarginLayoutParams)?.let {
                it.topMargin = bars.top
                it.leftMargin = bars.left
                it.rightMargin = bars.right
                binding.floatingToolbar.layoutParams = it
            }
            val dm = resources.displayMetrics
            val cfg = resources.configuration
            val screenWidthDp = cfg.screenWidthDp.toFloat()
            val screenHeightDp = cfg.screenHeightDp.toFloat()
            val isLand = cfg.orientation == Configuration.ORIENTATION_LANDSCAPE
            val smallSpacingDp = resources.getDimension(R.dimen.spacing_horizontal_small) / dm.density
            val largeSpacingDp = resources.getDimension(R.dimen.spacing_horizontal_large) / dm.density
            val progressBtnWidthDp = when {
                screenWidthDp >= 860f && isLand -> minOf(860f, screenWidthDp * 0.86f)
                isLand -> screenWidthDp - (smallSpacingDp * 2f)
                screenWidthDp >= 589f && screenHeightDp >= 411f -> (screenWidthDp * 0.86f) - (largeSpacingDp * 2f)
                else -> screenWidthDp - (largeSpacingDp * 2f)
            }
            val marginBetweenDp = resources.getDimension(R.dimen.horizontal_margin_between_buttons) / dm.density
            val availDp = (progressBtnWidthDp - marginBetweenDp).coerceAtLeast(160f)
            val tvMin = android.util.TypedValue().also { resources.getValue(R.dimen.button_min_width_ratio, it, true) }
            val tvMax = android.util.TypedValue().also { resources.getValue(R.dimen.button_max_width_ratio, it, true) }
            val minBtnPx = (availDp * tvMin.float * dm.density).toInt()
            val maxBtnPx = (availDp * tvMax.float * dm.density).toInt()
            binding.btnPrimary.minWidth = minBtnPx
            binding.btnPrimary.maxWidth = maxBtnPx

            val twoRowLp = binding.buttonsTwoRow.layoutParams
            if (isLand) {
                twoRowLp.width = android.view.ViewGroup.LayoutParams.WRAP_CONTENT
                binding.btnLater.minWidth = minBtnPx
                binding.btnLater.maxWidth = maxBtnPx
                binding.btnDownloadNow.minWidth = minBtnPx
                binding.btnDownloadNow.maxWidth = maxBtnPx
            } else {
                twoRowLp.width = android.view.ViewGroup.LayoutParams.MATCH_PARENT
                binding.btnLater.minWidth = 0
                binding.btnLater.maxWidth = Int.MAX_VALUE
                binding.btnDownloadNow.minWidth = 0
                binding.btnDownloadNow.maxWidth = Int.MAX_VALUE
            }
            binding.buttonsTwoRow.layoutParams = twoRowLp
            val screenHeightNoInsets = (dm.heightPixels - bars.top - bars.bottom).coerceAtLeast(0)
            val fivePercent = (screenHeightNoInsets * 0.05).toInt()
            binding.bottomButtonArea.setPadding(
                bars.left + (24 * dm.density).toInt(),
                (8 * dm.density).toInt(),
                bars.right + (24 * dm.density).toInt(),
                bars.bottom + fivePercent,
            )
            insets
        }

        prefs = PrefManager(this)
        setSupportActionBar(binding.toolbar)
        binding.toolbar.background = null
        supportActionBar?.apply {
            setDisplayHomeAsUpEnabled(true)
            setDisplayShowTitleEnabled(false)
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU &&
            ContextCompat.checkSelfPermission(this, Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
        ) {
            notifPermLauncher.launch(Manifest.permission.POST_NOTIFICATIONS)
        }

        UpdateCheckWorker.schedule(this, prefs.checkIntervalDays)

        lifecycleScope.launch {
            OtaDownloadService.state.collect { state ->
                renderDownloadState(state)
            }
        }

        binding.floatingToolbar.setNestedScrollView(binding.updateScroll)
        val gradRect = android.graphics.Rect()
        binding.updateScroll.viewTreeObserver.addOnScrollChangedListener {
            if (binding.updateContainer.visibility == View.VISIBLE) {
                binding.updateScroll.getHitRect(gradRect)
                val heroVisible = binding.heroImageTop.getLocalVisibleRect(gradRect)
                binding.gradationView.setBackgroundResource(
                    if (heroVisible) R.drawable.edge_dark_gradation else R.drawable.edge_gradation_for_text
                )
                binding.floatingToolbar.invalidateBlurTargetView()
            }
        }

        refreshDeviceInfo()
        if (intent?.getBooleanExtra(EXTRA_DEBUG_DOWNLOAD_UI_TEST, false) == true) {
            startDownloadUiTest()
        } else if (intent?.getBooleanExtra(EXTRA_SHOW_PENDING_UPDATE, false) == true) {
            prefs.getPendingUpdateInfo()?.let { renderUpdateAvailable(it) } ?: setupStartScreen()
        } else {
            setupStartScreen()
        }
    }

    override fun onConfigurationChanged(newConfig: Configuration) {
        super.onConfigurationChanged(newConfig)
        applyFullscreenIfNeeded()
        applyUpdateHeroOrientation()
        if (binding.updateContainer.visibility == View.VISIBLE) {
            setToolbarCircleBackground(true)
        }
        ViewCompat.requestApplyInsets(binding.rootContainer)
    }

    private var bannerLoadJob: Job? = null

    private fun applyUpdateHeroOrientation() {
        val cfg = resources.configuration
        val isLand = cfg.orientation == Configuration.ORIENTATION_LANDSCAPE
        val heroTopRes = if (isLand || cfg.screenWidthDp > cfg.screenHeightDp * 0.5) {
            R.drawable.software_update_image_wide_minor
        } else {
            R.drawable.software_update_image_square_minor
        }
        binding.heroCardLeft.visibility = if (isLand) View.VISIBLE else View.GONE
        binding.heroImageTopContainer.visibility = if (isLand) View.GONE else View.VISIBLE
        val lp = binding.updateScroll.layoutParams as android.widget.LinearLayout.LayoutParams
        lp.weight = if (isLand) 0.7f else 1.0f
        binding.updateScroll.layoutParams = lp

        bannerLoadJob?.cancel()
        val bannerUrl = activeUpdateInfo?.bannerImg?.trim().orEmpty()
        if (bannerUrl.isNotEmpty()) {
            val cached = BannerLoader.getCached(this, bannerUrl)
            if (cached != null) {
                BannerLoader.applyBitmap(cached, binding.heroImageTop, binding.heroImageLeft)
                return
            }
        }

        binding.heroImageTop.setImageResource(heroTopRes)
        binding.heroImageLeft.setImageResource(R.drawable.software_update_image_square_minor)
        val isNight = (cfg.uiMode and Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES
        if (isNight) {
            binding.heroImageTop.setColorFilter(0x26000000)
        } else {
            binding.heroImageTop.clearColorFilter()
        }

        if (bannerUrl.isNotEmpty()) {
            bannerLoadJob = lifecycleScope.launch {
                val bmp = BannerLoader.loadBitmap(this@MainActivity, bannerUrl)
                if (bmp != null && !isFinishing && !isDestroyed && activeUpdateInfo?.bannerImg?.trim() == bannerUrl) {
                    BannerLoader.applyBitmap(bmp, binding.heroImageTop, binding.heroImageLeft)
                }
            }
        }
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

    override fun onResume() {
        super.onResume()
        invalidateOptionsMenu()
        refreshDeviceInfo()
        refreshDeviceInfo()
    }

    override fun onCreateOptionsMenu(menu: Menu): Boolean {
        menuInflater.inflate(R.menu.menu_main, menu)
        if (binding.updateContainer.visibility == View.VISIBLE) {
            setToolbarCircleBackground(true)
        }
        return true
    }

    override fun onPrepareOptionsMenu(menu: Menu): Boolean {
        menu.findItem(R.id.action_local_update)?.isVisible = prefs.localUpdateUnlocked || prefs.debugUnlocked
        return super.onPrepareOptionsMenu(menu)
    }

    override fun onOptionsItemSelected(item: MenuItem): Boolean {
        return when (item.itemId) {
            android.R.id.home -> {
                finish()
                true
            }
            R.id.action_update_channel -> {
                showUpdateChannelMenu()
                true
            }
            R.id.action_last_update -> {
                startActivity(Intent(this, LastUpdateActivity::class.java))
                true
            }
            R.id.action_software_info -> {
                showSoftwareInformationDialog()
                true
            }
            R.id.action_local_update -> {
                localZipPicker.launch(arrayOf("application/zip", "application/octet-stream", "*/*"))
                true
            }
            R.id.action_settings -> {
                startActivity(Intent(this, SettingsActivity::class.java))
                true
            }
            else -> super.onOptionsItemSelected(item)
        }
    }

    @SuppressLint("RestrictedApi")
    private fun showUpdateChannelMenu() {
        val actionMenuView = (0 until binding.toolbar.childCount)
            .map { binding.toolbar.getChildAt(it) }
            .filterIsInstance<androidx.appcompat.widget.ActionMenuView>()
            .firstOrNull()
        val anchor = actionMenuView?.takeIf { it.childCount > 0 }?.getChildAt(actionMenuView.childCount - 1)
            ?: binding.toolbar

        val menuBuilder = androidx.appcompat.view.menu.MenuBuilder(this)
        menuInflater.inflate(R.menu.menu_update_channel, menuBuilder)
        val selectedId = when {
            prefs.isPreReleaseChannel() -> R.id.action_channel_pre_release
            else -> R.id.action_channel_release
        }
        menuBuilder.findItem(selectedId)?.isChecked = true
        menuBuilder.setCallback(object : androidx.appcompat.view.menu.MenuBuilder.Callback {
            override fun onMenuItemSelected(
                menu: androidx.appcompat.view.menu.MenuBuilder,
                item: MenuItem,
            ): Boolean {
                return when (item.itemId) {
                    R.id.action_channel_release -> {
                        if (prefs.updateChannel != PrefManager.CHANNEL_RELEASE) {
                            prefs.updateChannel = PrefManager.CHANNEL_RELEASE
                            prefs.clearInternalTestAuth()
                            item.isChecked = true
                            Toast.makeText(this@MainActivity, R.string.channel_switched_release, Toast.LENGTH_SHORT).show()
                            checkForUpdates()
                        }
                        true
                    }
                    R.id.action_channel_pre_release -> {
                        if (!prefs.isPreReleaseChannel()) {
                            AlertDialog.Builder(this@MainActivity)
                                .setTitle(R.string.channel_test_warning_title)
                                .setMessage(R.string.channel_test_warning_message)
                                .setPositiveButton(R.string.channel_test_warning_confirm) { _, _ ->
                                    prefs.updateChannel = PrefManager.CHANNEL_PRE_RELEASE
                                    prefs.clearInternalTestAuth()
                                    Toast.makeText(this@MainActivity, R.string.channel_switched_pre_release, Toast.LENGTH_SHORT).show()
                                    checkForUpdates()
                                }
                                .setNegativeButton(R.string.btn_cancel, null)
                                .show()
                        }
                        true
                    }
                    else -> false
                }
            }

            override fun onMenuModeChange(menu: androidx.appcompat.view.menu.MenuBuilder) = Unit
        })

        androidx.appcompat.view.menu.MenuPopupHelper(
            this,
            menuBuilder,
            anchor,
            true,
            androidx.appcompat.R.attr.actionOverflowMenuStyle,
        ).apply {
            gravity = android.view.Gravity.END
            val anchorLoc = IntArray(2)
            val toolbarLoc = IntArray(2)
            anchor.getLocationOnScreen(anchorLoc)
            binding.floatingToolbar.getLocationOnScreen(toolbarLoc)
            val isRtl = binding.floatingToolbar.layoutDirection == View.LAYOUT_DIRECTION_RTL
            val offsetX = if (isRtl) {
                toolbarLoc[0] - anchorLoc[0]
            } else {
                (toolbarLoc[0] + binding.floatingToolbar.width) - (anchorLoc[0] + anchor.width)
            }
            val offsetY = if (resources.configuration.screenHeightDp <= 580) {
                resources.getDimensionPixelOffset(androidx.appcompat.R.dimen.sesl_action_bar_overflow_popup_offset_y_small_height)
            } else {
                0
            }
            show(offsetX, offsetY)
            runCatching {
                val popupObj = javaClass.getMethod("getPopup").invoke(this)
                val listView = popupObj?.javaClass?.getMethod("getListView")?.invoke(popupObj) as? View
                listView?.rootView?.let(SeslSurfaceHighlight::observeWindow)
            }
        }
    }

    private fun showInternalTestPasswordDialog() {
        val density = resources.displayMetrics.density
        val container = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            val padH = (24 * density).toInt()
            val padV = (12 * density).toInt()
            setPadding(padH, padV, padH, 0)
        }
        val input = EditText(this).apply {
            hint = getString(R.string.channel_password_hint)
            inputType = InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_VARIATION_PASSWORD
            isSingleLine = true
        }
        val statusText = TextView(this).apply {
            visibility = View.GONE
            setTextColor(getColor(android.R.color.holo_red_light))
            setPadding(0, (8 * density).toInt(), 0, 0)
        }
        container.addView(input)
        container.addView(statusText)

        val dialog = AlertDialog.Builder(this)
            .setTitle(R.string.channel_password_title)
            .setView(container)
            .setNegativeButton(android.R.string.cancel, null)
            .setPositiveButton(android.R.string.ok, null)
            .create()

        dialog.setOnShowListener {
            val positiveBtn = dialog.getButton(AlertDialog.BUTTON_POSITIVE)
            positiveBtn.setOnClickListener {
                val password = input.text?.toString().orEmpty()
                if (password.isEmpty()) {
                    statusText.text = getString(R.string.channel_password_empty)
                    statusText.visibility = View.VISIBLE
                    return@setOnClickListener
                }
                positiveBtn.isEnabled = false
                input.isEnabled = false
                statusText.setTextColor(getColor(android.R.color.darker_gray))
                statusText.text = getString(R.string.channel_verifying)
                statusText.visibility = View.VISIBLE

                val device = if (prefs.simEnabled) prefs.simDevice else SystemUtils.getDeviceCodename()
                val internalUrl = prefs.resolveInternalTestJsonUrl(device)

                lifecycleScope.launch(Dispatchers.IO) {
                    var conn: HttpURLConnection? = null
                    try {
                        conn = SystemUtils.openHttpConnectionWithRedirects(internalUrl, 15_000, 15_000)
                        if (conn.responseCode !in 200..299) {
                            throw IllegalStateException("HTTP ${conn.responseCode}")
                        }
                        val rawBody = conn.inputStream.bufferedReader().use { it.readText() }
                        if (!ChannelCrypto.isEncryptedPayload(rawBody)) {
                            throw IllegalStateException("Encrypted channel manifest required")
                        }
                        val (_, derivedKeyB64) = ChannelCrypto.decryptPayloadWithPassword(rawBody, password)
                        val encPw = ChannelCrypto.encryptPasswordForStorage(password)
                        withContext(Dispatchers.Main) {
                            prefs.internalTestKeyBase64 = derivedKeyB64
                            prefs.internalTestPwEncBase64 = encPw
                            prefs.updateChannel = PrefManager.CHANNEL_INTERNAL_TEST
                            invalidateOptionsMenu()
                            dialog.dismiss()
                            Toast.makeText(this@MainActivity, R.string.channel_switched_internal, Toast.LENGTH_SHORT).show()
                            checkForUpdates()
                        }
                    } catch (e: javax.crypto.AEADBadTagException) {
                        withContext(Dispatchers.Main) {
                            positiveBtn.isEnabled = true
                            input.isEnabled = true
                            statusText.setTextColor(getColor(android.R.color.holo_red_light))
                            statusText.text = getString(R.string.channel_password_wrong)
                            statusText.visibility = View.VISIBLE
                        }
                    } catch (e: Exception) {
                        withContext(Dispatchers.Main) {
                            positiveBtn.isEnabled = true
                            input.isEnabled = true
                            statusText.setTextColor(getColor(android.R.color.holo_red_light))
                            statusText.text = getString(R.string.channel_fetch_failed, e.message ?: internalUrl)
                            statusText.visibility = View.VISIBLE
                        }
                    } finally {
                        conn?.disconnect()
                    }
                }
            }
        }
        dialog.show()
    }

    private fun showLastUpdateDialog() {
        val shortVer = SystemUtils.getShortVersion()
        val baseVer = SystemUtils.getBaseVersion()
        val sb = StringBuilder()
        sb.append(getString(R.string.last_update_successful))
        sb.append("\n• ").append(getString(R.string.sw_info_current, "OneROM $shortVer"))
        if (baseVer.isNotBlank()) {
            sb.append("\n• Base: ").append(baseVer)
        }
        sb.append("\n• ").append(getString(R.string.sw_info_build_date, SystemUtils.getFormattedBuildDate()))
        sb.append("\n• ").append(getString(R.string.sw_info_updater, BuildConfig.VERSION_NAME, BuildConfig.VERSION_CODE))
        val spl = Build.VERSION.SECURITY_PATCH
        if (spl.isNotBlank()) {
            sb.append("\n• ").append(getString(R.string.sw_info_patch, spl))
        }
        AlertDialog.Builder(this)
            .setTitle(R.string.menu_last_update)
            .setMessage(sb.toString())
            .setPositiveButton(android.R.string.ok, null)
            .show()
    }

    private fun showSoftwareInformationDialog() {
        val shortVer = SystemUtils.getShortVersion()
        val baseVer = SystemUtils.getBaseVersion()
        val sb = StringBuilder()
        sb.append("• ").append(getString(R.string.sw_info_android, Build.VERSION.RELEASE))
        sb.append("\n• ").append(getString(R.string.sw_info_current, "OneROM $shortVer"))
        if (baseVer.isNotBlank()) {
            sb.append("\n• Base: ").append(baseVer)
        }
        val spl = Build.VERSION.SECURITY_PATCH
        if (spl.isNotBlank()) {
            sb.append("\n• ").append(getString(R.string.sw_info_patch, spl))
        }
        sb.append("\n• ").append(getString(R.string.sw_info_build_date, SystemUtils.getFormattedBuildDate()))
        sb.append("\n• ").append(getString(R.string.sw_info_updater, BuildConfig.VERSION_NAME, BuildConfig.VERSION_CODE))
        AlertDialog.Builder(this)
            .setTitle(R.string.menu_software_info)
            .setMessage(sb.toString())
            .setPositiveButton(android.R.string.ok, null)
            .show()
    }

    private fun applyFloatingItemBgState(show: Boolean) {
        for (i in 0 until binding.floatingToolbar.childCount) {
            val child = binding.floatingToolbar.getChildAt(i)
            if (child.javaClass.simpleName == "SeslProjectionView") {
                child.visibility = if (show) View.VISIBLE else View.GONE
            }
        }
        if (show) {
            binding.floatingToolbar.showFloatingItemBackground(true, false)
            binding.floatingToolbar.startFloatingItemBackgroundRectAnimation(false)
        } else {
            binding.floatingToolbar.showFloatingItemBackground(false, false)
        }
    }

    private fun setToolbarCircleBackground(enabled: Boolean) {
        val showTopBanner = binding.updateContainer.visibility == View.VISIBLE &&
            resources.configuration.orientation != Configuration.ORIENTATION_LANDSCAPE
        binding.gradationView.visibility = if (showTopBanner) View.VISIBLE else View.GONE
        val isNight = (resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES
        WindowCompat.getInsetsController(window, window.decorView).isAppearanceLightStatusBars =
            if (showTopBanner) false else !isNight
        applyFloatingItemBgState(true)
        binding.floatingToolbar.post {
            applyFloatingItemBgState(true)
        }
    }

    private fun setupStartScreen() {
        binding.heroContainer.animate().cancel()
        binding.updateContainer.animate().cancel()
        binding.buttonsTwoRow.animate().cancel()
        binding.heroContainer.alpha = 1f
        binding.heroContainer.translationX = 0f
        binding.updateContainer.alpha = 1f
        binding.updateContainer.translationX = 0f
        binding.buttonsTwoRow.alpha = 1f
        setToolbarCircleBackground(true)
        binding.tvInformationOneui.text = "One UI 9.5"
        binding.tvInformationOneui.setOnClickListener {
            if (prefs.localUpdateUnlocked) {
                Toast.makeText(this, "Local update mode is already enabled", Toast.LENGTH_SHORT).show()
                return@setOnClickListener
            }
            val now = android.os.SystemClock.elapsedRealtime()
            if (now - localUnlockLastTapMs > 1800L) {
                localUnlockTapCount = 0
            }
            localUnlockLastTapMs = now
            localUnlockTapCount++
            val remaining = 7 - localUnlockTapCount
            if (remaining <= 0) {
                prefs.localUpdateUnlocked = true
                invalidateOptionsMenu()
                Toast.makeText(this, "Local update mode unlocked", Toast.LENGTH_SHORT).show()
            } else if (remaining <= 4) {
                Toast.makeText(this, "$remaining taps away from local update mode", Toast.LENGTH_SHORT).show()
            }
        }

        val currentBuildId = "${SystemUtils.getInstalledVersion()}|${Build.FINGERPRINT}"
        val savedPath = prefs.downloadedZipPath
        if (!savedPath.isNullOrBlank() && File(savedPath).exists()) {
            val fromBuild = prefs.downloadedFromBuild
            if (!fromBuild.isNullOrBlank() && fromBuild != currentBuildId) {
                File(savedPath).delete()
                prefs.downloadedZipPath = null
                prefs.downloadedVersion = null
                prefs.downloadedFromBuild = null
                OtaDownloadService.resetState()
            } else {
                renderReadyToInstall(savedPath, prefs.downloadedVersion ?: "OneROM")
                return
            }
        }

        uiTestJob?.cancel()
        binding.heroContainer.visibility = View.VISIBLE
        binding.updateContainer.visibility = View.GONE
        binding.progressContainer.visibility = View.GONE
        binding.buttonsTwoRow.visibility = View.GONE
        binding.singleButtonFrame.visibility = View.VISIBLE
        binding.btnSecondary.visibility = View.GONE
        binding.btnPrimary.setText(R.string.btn_check)
        binding.btnPrimary.setOnClickListener { checkForUpdates() }

        startSamsungEntryAnimations()
    }

    /** Exact S25 UpdateCheckActivity entry animation timings and interpolator. */
    private fun startSamsungEntryAnimations() {
        val interpolator = PathInterpolator(0.25f, 0.0f, 0.25f, 1.0f)

        val titleAlpha = ObjectAnimator.ofFloat(binding.tvInformationOneui, "alpha", 0f, 1f).apply {
            duration = 1000L
            this.interpolator = interpolator
        }
        val glowAlpha = ObjectAnimator.ofFloat(binding.imageviewOneui, "alpha", 0f, 1f).apply {
            duration = 1000L
            this.interpolator = interpolator
        }
        val glowScaleX = ObjectAnimator.ofFloat(binding.imageviewOneui, "scaleX", 0f, 1f).apply {
            duration = 1500L
            this.interpolator = interpolator
        }
        val glowScaleY = ObjectAnimator.ofFloat(binding.imageviewOneui, "scaleY", 0f, 1f).apply {
            duration = 1500L
            this.interpolator = interpolator
        }
        val btnAlpha = ObjectAnimator.ofFloat(binding.btnPrimary, "alpha", 0f, 1f).apply {
            duration = 1000L
            this.interpolator = interpolator
        }

        AnimatorSet().apply {
            playTogether(titleAlpha, glowAlpha, glowScaleX, glowScaleY, btnAlpha)
            start()
        }
    }

    /** Exact S25 NoUpdatableVersionActivity body fade-in animation. */
    private fun animateBodyMessage(text: String) {
        binding.tvInformationBody.text = text
        binding.tvInformationBody.alpha = 0f
        ObjectAnimator.ofFloat(binding.tvInformationBody, "alpha", 0f, 1f).apply {
            duration = 667L
            startDelay = 133L
            interpolator = PathInterpolator(0.7f, 0.0f, 0.83f, 0.83f)
            start()
        }
    }

    private var textFadeAnimator: ValueAnimator? = null

    private fun setCheckingState(checking: Boolean) {
        binding.btnPrimary.isEnabled = !checking
        binding.progressCircle.animate().cancel()
        textFadeAnimator?.cancel()
        val solidText = 0xFFFAFAFF.toInt()
        val transparentText = 0x00FAFAFF
        if (checking) {
            if (binding.btnPrimary.width > 0) {
                binding.btnPrimary.minWidth = binding.btnPrimary.width
            }
            textFadeAnimator = ValueAnimator.ofArgb(binding.btnPrimary.currentTextColor, transparentText).apply {
                duration = 120L
                addUpdateListener { binding.btnPrimary.setTextColor(it.animatedValue as Int) }
                start()
            }
            binding.progressCircle.alpha = 0f
            binding.progressCircle.visibility = View.VISIBLE
            binding.progressCircle.animate()
                .alpha(1f)
                .setStartDelay(60L)
                .setDuration(160L)
                .start()
        } else {
            binding.btnPrimary.setTextColor(transparentText)
            val fadeInText = {
                textFadeAnimator?.cancel()
                textFadeAnimator = ValueAnimator.ofArgb(transparentText, solidText).apply {
                    duration = 200L
                    addUpdateListener { binding.btnPrimary.setTextColor(it.animatedValue as Int) }
                    start()
                }
                binding.btnPrimary.post { binding.btnPrimary.minWidth = 0 }
            }
            if (binding.progressCircle.visibility == View.VISIBLE) {
                binding.progressCircle.animate()
                    .alpha(0f)
                    .setStartDelay(0L)
                    .setDuration(150L)
                    .withEndAction {
                        binding.progressCircle.visibility = View.GONE
                        fadeInText()
                    }
                    .start()
            } else {
                binding.progressCircle.visibility = View.GONE
                binding.btnPrimary.setTextColor(solidText)
                binding.btnPrimary.post { binding.btnPrimary.minWidth = 0 }
            }
        }
    }

    private fun refreshDeviceInfo() {
        lifecycleScope.launch(Dispatchers.IO) {
            val granted = RootUtils.isRootAvailable()
            hasRoot = granted
        }
    }

    private fun showKernelSuRootDialog() {
        val ksuIntent = packageManager.getLaunchIntentForPackage("com.rifsxd.ksunext")
            ?: packageManager.getLaunchIntentForPackage("me.weishu.kernelsu")
        val builder = AlertDialog.Builder(this)
            .setTitle(R.string.root_prompt_title)
            .setMessage(R.string.root_prompt_message)
            .setOnCancelListener { rootPromptDismissed = true }
        if (ksuIntent != null) {
            builder
                .setNegativeButton(R.string.btn_later) { _, _ -> rootPromptDismissed = true }
                .setPositiveButton(R.string.btn_open_kernelsu) { _, _ ->
                    rootPromptDismissed = false
                    startActivity(ksuIntent)
                }
        } else {
            builder.setPositiveButton(android.R.string.ok) { _, _ -> rootPromptDismissed = true }
        }
        rootPromptDialog = builder.show()
    }

    private fun checkForUpdates() {
        setCheckingState(true)
        val checkStartMs = android.os.SystemClock.elapsedRealtime()
        binding.tvInformationBody.alpha = 0f

        val device = if (prefs.simEnabled) prefs.simDevice else SystemUtils.getDeviceCodename()
        val currentVersion = if (prefs.simEnabled) prefs.simVersion else SystemUtils.getEffectiveVersion(this)
        fun fetchManifestBody(targetUrl: String): String {
            var conn: HttpURLConnection? = null
            try {
                conn = SystemUtils.openHttpConnectionWithRedirects(targetUrl, 15_000, 15_000)
                if (conn.responseCode !in 200..299) {
                    throw IllegalStateException("HTTP ${conn.responseCode}")
                }
                val rawBody = conn.inputStream.bufferedReader().use { it.readText() }
                return prefs.decodeManifestBody(rawBody)
            } finally {
                conn?.disconnect()
            }
        }

        lifecycleScope.launch(Dispatchers.IO) {
            try {
                val installedVersion = SystemUtils.getInstalledVersion()
                val installedEntry: RomUpdateInfo?
                val matchedUpdate: RomUpdateInfo?
                if (prefs.isPreReleaseChannel()) {
                    val relResult = runCatching { fetchManifestBody(prefs.resolveReleaseJsonUrl(device)) }
                    val preResult = runCatching { fetchManifestBody(prefs.resolvePreReleaseJsonUrl(device)) }
                    if (relResult.isFailure && preResult.isFailure) {
                        throw (preResult.exceptionOrNull() ?: relResult.exceptionOrNull()!!)
                    }
                    val relBody = relResult.getOrNull()
                    val preBody = preResult.getOrNull()
                    val relInstalled = relBody?.let { RomUpdateInfo.findInstalledEntry(it, installedVersion) }
                    val preInstalled = preBody?.let { RomUpdateInfo.findInstalledEntry(it, installedVersion) }
                    installedEntry = preInstalled ?: relInstalled
                    val relMatch = relBody?.let { RomUpdateInfo.findMatchingUpdate(it, currentVersion) }
                    val preMatch = preBody?.let { RomUpdateInfo.findMatchingUpdate(it, currentVersion) }
                    matchedUpdate = RomUpdateInfo.pickNewerUpdate(relMatch, preMatch)
                } else {
                    val body = fetchManifestBody(prefs.resolveJsonUrl(device))
                    installedEntry = RomUpdateInfo.findInstalledEntry(body, installedVersion)
                    matchedUpdate = RomUpdateInfo.findMatchingUpdate(body, currentVersion)
                }
                if (installedEntry != null) {
                    prefs.lastInstalledLatest = SystemUtils.getBuildDateYyyymmdd()
                    prefs.lastInstalledChangelog = installedEntry.changelogMd
                    prefs.lastInstalledSize = installedEntry.fileSize
                }
                val appUpdate = fetchAppUpdateSafe()
                val remainingMs = 900L - (android.os.SystemClock.elapsedRealtime() - checkStartMs)
                if (remainingMs > 0L) delay(remainingMs)

                withContext(Dispatchers.Main) {
                    setCheckingState(false)
                    if (appUpdate != null && appUpdate.versionCode > BuildConfig.VERSION_CODE && appUpdate.downloadUrl.isNotBlank()) {
                        binding.heroContainer.visibility = View.VISIBLE
                        binding.updateContainer.visibility = View.GONE
                        binding.progressContainer.visibility = View.GONE
                        binding.buttonsTwoRow.visibility = View.GONE
                        binding.singleButtonFrame.visibility = View.VISIBLE
                        binding.btnSecondary.visibility = View.GONE
                        binding.btnPrimary.setText(R.string.btn_check)
                        binding.btnPrimary.setOnClickListener { checkForUpdates() }
                        val ver = appUpdate.versionName.ifBlank { appUpdate.versionCode.toString() }
                        animateBodyMessage(getString(R.string.app_update_title, ver))
                        showAppUpdateDialog(appUpdate) {
                            if (matchedUpdate != null) {
                                renderUpdateAvailable(matchedUpdate)
                            } else {
                                renderUpToDate()
                            }
                        }
                    } else if (matchedUpdate != null) {
                        renderUpdateAvailable(matchedUpdate)
                    } else {
                        renderUpToDate()
                    }
                }
            } catch (e: Exception) {
                val remainingMs = 900L - (android.os.SystemClock.elapsedRealtime() - checkStartMs)
                if (remainingMs > 0L) delay(remainingMs)
                withContext(Dispatchers.Main) {
                    setCheckingState(false)
                    binding.heroContainer.visibility = View.VISIBLE
                    binding.updateContainer.visibility = View.GONE
                    binding.progressContainer.visibility = View.GONE
                    binding.buttonsTwoRow.visibility = View.GONE
                    binding.singleButtonFrame.visibility = View.VISIBLE
                    binding.btnSecondary.visibility = View.GONE
                    binding.btnPrimary.setText(R.string.btn_check)
                    binding.btnPrimary.setOnClickListener { checkForUpdates() }
                    val isOffline = isNetworkOfflineError(e)
                    if (isOffline) {
                        animateBodyMessage("You're offline. Connect to Wi-Fi or mobile data to check for updates.")
                        showOfflineDialog()
                    } else {
                        val realErr = e.message?.takeIf { it.isNotBlank() } ?: e.javaClass.simpleName
                        animateBodyMessage("${getString(R.string.status_error)}: $realErr")
                    }
                }
            }
        }
    }

    private fun isNetworkOfflineError(e: Throwable): Boolean {
        val msg = e.message.orEmpty()
        return e is UnknownHostException ||
            e is ConnectException ||
            e is SocketTimeoutException ||
            msg.contains("Unable to resolve host", ignoreCase = true) ||
            msg.contains("No address associated with hostname", ignoreCase = true) ||
            msg.contains("Network is unreachable", ignoreCase = true) ||
            msg.contains("ENETUNREACH", ignoreCase = true)
    }

    private fun showOfflineDialog() {
        if (isFinishing || isDestroyed) return
        AlertDialog.Builder(this)
            .setTitle("You're offline")
            .setMessage(
                "Can't check for updates right now because your device has no internet connection " +
                    "or the update server hostname couldn't be resolved.\n\n" +
                    "Check your Wi-Fi or mobile data connection, or tap below to automatically check once you're back online."
            )
            .setPositiveButton("Auto-check when online") { _, _ ->
                registerAutoCheckWhenOnline()
            }
            .setNegativeButton(android.R.string.ok, null)
            .show()
    }

    private fun registerAutoCheckWhenOnline() {
        val cm = getSystemService(CONNECTIVITY_SERVICE) as? ConnectivityManager ?: return
        unregisterAutoCheckWhenOnline()
        val request = NetworkRequest.Builder()
            .addCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
            .addCapability(NetworkCapabilities.NET_CAPABILITY_VALIDATED)
            .build()
        val callback = object : ConnectivityManager.NetworkCallback() {
            override fun onAvailable(network: Network) {
                runOnUiThread {
                    unregisterAutoCheckWhenOnline()
                    if (!isFinishing && !isDestroyed) {
                        Toast.makeText(
                            this@MainActivity,
                            "Connection restored. Checking for updates…",
                            Toast.LENGTH_SHORT
                        ).show()
                        checkForUpdates()
                    }
                }
            }
        }
        offlineNetworkCallback = callback
        runCatching { cm.registerNetworkCallback(request, callback) }
        animateBodyMessage("Waiting for an internet connection… Will check automatically once online.")
        Toast.makeText(this, "Will check automatically once connected", Toast.LENGTH_SHORT).show()
    }

    private fun unregisterAutoCheckWhenOnline() {
        val cb = offlineNetworkCallback ?: return
        offlineNetworkCallback = null
        val cm = getSystemService(CONNECTIVITY_SERVICE) as? ConnectivityManager ?: return
        runCatching { cm.unregisterNetworkCallback(cb) }
    }

    override fun onDestroy() {
        unregisterAutoCheckWhenOnline()
        super.onDestroy()
    }

    private fun renderUpToDate() {
        SystemUtils.syncOtaBadge(this, "none", "")
        setToolbarCircleBackground(true)
        binding.heroContainer.visibility = View.VISIBLE
        binding.updateContainer.visibility = View.GONE
        binding.progressContainer.visibility = View.GONE
        binding.buttonsTwoRow.visibility = View.GONE
        binding.singleButtonFrame.visibility = View.VISIBLE
        binding.btnSecondary.visibility = View.GONE
        binding.btnPrimary.setText(R.string.btn_check)
        binding.btnPrimary.setOnClickListener { checkForUpdates() }
        animateBodyMessage(getString(R.string.status_up_to_date))
    }

    private fun renderUpdateAvailable(info: RomUpdateInfo, isUiTest: Boolean = false) {
        val shouldAnimateTransition = !isUiTest && binding.heroContainer.visibility == View.VISIBLE
        setToolbarCircleBackground(true)
        activeUpdateInfo = info
        if (!isUiTest) {
            prefs.savePendingUpdateInfo(info)
            SystemUtils.syncOtaBadge(this, "available", info.romVersion)
        }
        applyUpdateHeroOrientation()
        binding.heroContainer.animate().cancel()
        binding.updateContainer.animate().cancel()
        binding.buttonsTwoRow.animate().cancel()
        binding.cautionSection.visibility = View.GONE
        binding.progressContainer.visibility = View.GONE
        binding.btnSecondary.visibility = View.GONE
        binding.singleButtonFrame.visibility = View.GONE

        if (shouldAnimateTransition) {
            val slideDist = (binding.rootContainer.width.takeIf { it > 0 } ?: resources.displayMetrics.widthPixels) * 0.14f
            val oneUiInterp = android.view.animation.PathInterpolator(0.22f, 0.25f, 0f, 1f)
            binding.heroContainer.animate()
                .alpha(0f)
                .translationX(-slideDist * 0.5f)
                .setDuration(200L)
                .setInterpolator(oneUiInterp)
                .withEndAction {
                    binding.heroContainer.visibility = View.GONE
                    binding.heroContainer.alpha = 1f
                    binding.heroContainer.translationX = 0f
                }
                .start()

            binding.updateContainer.alpha = 0f
            binding.updateContainer.translationX = slideDist
            binding.updateContainer.visibility = View.VISIBLE
            binding.updateContainer.animate()
                .alpha(1f)
                .translationX(0f)
                .setDuration(380L)
                .setInterpolator(oneUiInterp)
                .start()

            binding.buttonsTwoRow.alpha = 0f
            binding.buttonsTwoRow.visibility = View.VISIBLE
            binding.buttonsTwoRow.animate()
                .alpha(1f)
                .setDuration(280L)
                .setStartDelay(80L)
                .setInterpolator(oneUiInterp)
                .start()
        } else {
            binding.heroContainer.visibility = View.GONE
            binding.heroContainer.alpha = 1f
            binding.heroContainer.translationX = 0f
            binding.updateContainer.alpha = 1f
            binding.updateContainer.translationX = 0f
            binding.updateContainer.visibility = View.VISIBLE
            binding.buttonsTwoRow.alpha = 1f
            binding.buttonsTwoRow.visibility = View.VISIBLE
        }

        binding.tvMainOneui.text = info.romName.ifBlank { "OneROM" }
        binding.updateTitle.setText(R.string.update_confirm_title)
        binding.tvMainBody.setText(R.string.update_confirm_mobile_warning)
        binding.changelogBody.text = info.changelogMd.ifBlank { "-" }
        binding.updateMeta.text = buildString {
            append("${getString(R.string.label_installed_version)}: ${info.romVersion}")
            if (info.fileSize.isNotBlank()) append("\nSize: ${info.fileSize}")
            if (info.romDate.isNotBlank()) append("\n${getString(R.string.label_build_date)}: ${info.romDate}")
        }

        binding.btnLater.setText(R.string.btn_later)
        binding.btnLater.setOnClickListener {
            uiTestJob?.cancel()
            setupStartScreen()
        }
        binding.btnDownloadNow.isEnabled = true
        binding.btnDownloadNow.setText(R.string.btn_download)
        binding.btnDownloadNow.setOnClickListener {
            if (isUiTest) {
                OtaDownloadService.startSimulated(this, info.romVersion)
                return@setOnClickListener
            }
            if (info.downloadUrl.isBlank()) {
                Toast.makeText(this, "Missing download_url in update JSON", Toast.LENGTH_LONG).show()
                return@setOnClickListener
            }
            if (prefs.wifiOnly && !SystemUtils.isWifiConnected(this)) {
                Toast.makeText(this, R.string.wifi_blocked_msg, Toast.LENGTH_LONG).show()
                return@setOnClickListener
            }
            binding.btnDownloadNow.isEnabled = false
            binding.btnDownloadNow.text = "Connecting…"
            binding.progressContainer.visibility = View.VISIBLE
            binding.downloadProgress.isIndeterminate = true
            binding.progressLabel.text = "Connecting to server…"
            binding.progressPercent.text = ""
            OtaDownloadService.start(this, info.downloadUrl, info.romVersion, info.sha256)
        }
    }

    private fun startDownloadUiTest() {
        val sample = RomUpdateInfo(
            romName = "OneROM 9.5.3",
            romDevice = SystemUtils.getDeviceCodename(),
            romVersion = "9.5.3",
            romLatest = 20261207L,
            bannerImg = "",
            changelogMd = "• One UI 9.5 / Android 17 QPR2 Security Patch\n• Improved OneROM Updates UI\n• Kernel & performance optimizations\n• Bug fixes and stability improvements",
            downloadUrl = "https://example.invalid/OneROM_Zeta_9.5.0.4.zip",
            fileSize = "6.4 GB",
            sha256 = "",
            romDate = "December 7, 2026",
        )
        renderUpdateAvailable(sample, isUiTest = true)
    }

    private fun runSimulatedDownloadProgress(info: RomUpdateInfo) {
        uiTestJob?.cancel()
        uiTestJob = lifecycleScope.launch {
            val totalBytes = 6_400L * 1024L * 1024L
            for (pct in 0..100 step 2) {
                val downloaded = (totalBytes * pct) / 100L
                renderDownloadState(
                    DownloadState.Downloading(pct, downloaded, totalBytes),
                    onCancel = {
                        uiTestJob?.cancel()
                        renderUpdateAvailable(info, isUiTest = true)
                    },
                )
                delay(90L)
            }
            renderReadyToInstall("/storage/emulated/0/Download/OneROMUpdater/OneROM_Zeta_${info.romVersion}.zip", info.romVersion)
        }
    }

    private fun renderDownloadState(state: DownloadState, onCancel: (() -> Unit)? = null) {
        when (state) {
            is DownloadState.Idle -> Unit
            is DownloadState.Downloading -> {
                binding.btnDownloadNow.isEnabled = true
                binding.downloadProgress.isIndeterminate = false
                if (uiTestJob == null) {
                    SystemUtils.syncOtaBadge(this, "downloading", activeUpdateInfo?.romVersion.orEmpty())
                }
                setToolbarCircleBackground(true)
                if (binding.progressContainer.visibility != View.VISIBLE ||
                    binding.updateContainer.visibility != View.VISIBLE ||
                    binding.buttonsTwoRow.visibility != View.VISIBLE ||
                    binding.btnLater.text != "Pause"
                ) {
                    applyUpdateHeroOrientation()
                    binding.heroContainer.visibility = View.GONE
                    binding.updateContainer.visibility = View.VISIBLE
                    binding.cautionSection.visibility = View.GONE
                    binding.progressContainer.visibility = View.VISIBLE
                    val info = activeUpdateInfo ?: prefs.getPendingUpdateInfo()?.also { activeUpdateInfo = it }
                    if (info != null) {
                        binding.tvMainOneui.text = info.romName.ifBlank { "OneROM" }
                        binding.tvMainBody.setText(R.string.update_confirm_mobile_warning)
                        binding.changelogBody.text = info.changelogMd.ifBlank { "-" }
                        binding.updateMeta.text = buildString {
                            append("${getString(R.string.label_installed_version)}: ${info.romVersion}")
                            val sz = info.fileSize.ifBlank {
                                if (state.totalBytes > 0L) android.text.format.Formatter.formatShortFileSize(this@MainActivity, state.totalBytes) else ""
                            }
                            if (sz.isNotBlank()) append("\n${getString(R.string.label_size, sz)}")
                            if (info.romDate.isNotBlank()) append("\n${getString(R.string.label_build_date)}: ${info.romDate}")
                        }
                    }
                    binding.updateTitle.setText(R.string.status_downloading)
                    binding.btnSecondary.visibility = View.GONE
                    binding.singleButtonFrame.visibility = View.GONE
                    binding.buttonsTwoRow.visibility = View.VISIBLE
                    binding.btnLater.isEnabled = true
                    binding.btnLater.text = "Pause"
                    binding.btnLater.setOnClickListener {
                        if (onCancel != null) onCancel() else OtaDownloadService.pause(this)
                    }
                    binding.btnDownloadNow.isEnabled = true
                    binding.btnDownloadNow.setText(R.string.btn_cancel)
                    binding.btnDownloadNow.setOnClickListener {
                        if (onCancel != null) {
                            onCancel()
                        } else {
                            OtaDownloadService.cancel(this)
                            Toast.makeText(this, "Download cancelled and files deleted", Toast.LENGTH_SHORT).show()
                        }
                        setupStartScreen()
                    }
                }
                val wantIndeterminate = state.totalBytes <= 0
                if (binding.downloadProgress.isIndeterminate != wantIndeterminate) {
                    binding.downloadProgress.isIndeterminate = wantIndeterminate
                }
                if (!wantIndeterminate) {
                    val permille = ((state.downloadedBytes * 1000L) / state.totalBytes).toInt().coerceIn(0, 1000)
                    if (binding.downloadProgress.progress != permille) {
                        binding.downloadProgress.progress = permille
                    }
                }
                val dlMb = state.downloadedBytes / (1024f * 1024f)
                val totalMb = state.totalBytes / (1024f * 1024f)
                val baseText = if (state.totalBytes > 0) {
                    String.format("%.1f MB / %.1f MB", dlMb, totalMb)
                } else {
                    String.format("%.1f MB", dlMb)
                }
                val speedPart = if (state.speedBps > 0L) " • ${OtaDownloadService.formatSpeed(state.speedBps)}" else ""
                val etaPart = if (state.etaSeconds >= 0L) " • ${OtaDownloadService.formatEta(state.etaSeconds)}" else ""
                binding.progressLabel.text = "$baseText$speedPart$etaPart"
                binding.progressPercent.text = "${state.progress}%"
            }
            is DownloadState.Paused -> {
                binding.updateTitle.text = "Download paused"
                binding.progressContainer.visibility = View.VISIBLE
                binding.downloadProgress.isIndeterminate = false
                if (state.totalBytes > 0) {
                    val permille = ((state.downloadedBytes * 1000L) / state.totalBytes).toInt().coerceIn(0, 1000)
                    binding.downloadProgress.progress = permille
                }
                val dlMb = state.downloadedBytes / (1024f * 1024f)
                val totalMb = state.totalBytes / (1024f * 1024f)
                binding.progressLabel.text = if (state.totalBytes > 0) {
                    String.format("%.1f MB / %.1f MB (paused)", dlMb, totalMb)
                } else {
                    String.format("%.1f MB (paused)", dlMb)
                }
                binding.progressPercent.text = "${state.progress}%"
                binding.btnSecondary.visibility = View.GONE
                binding.singleButtonFrame.visibility = View.GONE
                binding.buttonsTwoRow.visibility = View.VISIBLE
                binding.btnLater.isEnabled = true
                binding.btnLater.setText(R.string.btn_cancel)
                binding.btnLater.setOnClickListener {
                    OtaDownloadService.cancel(this)
                    Toast.makeText(this, "Download cancelled and files deleted", Toast.LENGTH_SHORT).show()
                    setupStartScreen()
                }
                binding.btnDownloadNow.isEnabled = true
                binding.btnDownloadNow.text = "Resume"
                binding.btnDownloadNow.setOnClickListener {
                    binding.btnDownloadNow.isEnabled = false
                    binding.btnDownloadNow.text = "Resuming…"
                    OtaDownloadService.start(this, state.url, state.version, state.sha256)
                }
            }
            is DownloadState.Verifying -> {
                binding.updateTitle.setText(R.string.status_verifying)
                binding.progressContainer.visibility = View.VISIBLE
                binding.downloadProgress.isIndeterminate = true
                setCheckingState(true)
            }
            is DownloadState.Completed -> {
                binding.btnDownloadNow.isEnabled = true
                binding.downloadProgress.isIndeterminate = false
                setCheckingState(false)
                renderReadyToInstall(state.filePath, state.version)
            }
            is DownloadState.Error -> {
                setCheckingState(false)
                binding.heroContainer.visibility = View.VISIBLE
                binding.updateContainer.visibility = View.GONE
                binding.progressContainer.visibility = View.GONE
                binding.buttonsTwoRow.visibility = View.GONE
                binding.singleButtonFrame.visibility = View.VISIBLE
                binding.btnPrimary.alpha = 1f
                binding.btnPrimary.setText(R.string.btn_check)
                binding.btnPrimary.setOnClickListener { checkForUpdates() }
                animateBodyMessage(state.message)
            }
        }
    }

    private fun renderReadyToInstall(filePath: String, version: String) {
        SystemUtils.syncOtaBadge(this, "ready", version)
        setToolbarCircleBackground(true)
        uiTestJob?.cancel()
        val info = activeUpdateInfo ?: prefs.getPendingUpdateInfo()?.also { activeUpdateInfo = it }
        applyUpdateHeroOrientation()
        binding.heroContainer.animate().cancel()
        binding.updateContainer.animate().cancel()
        binding.buttonsTwoRow.animate().cancel()
        binding.heroContainer.visibility = View.GONE
        binding.updateContainer.alpha = 1f
        binding.updateContainer.translationX = 0f
        binding.updateContainer.visibility = View.VISIBLE
        binding.progressContainer.visibility = View.GONE
        binding.btnSecondary.visibility = View.GONE
        binding.singleButtonFrame.visibility = View.GONE
        binding.buttonsTwoRow.alpha = 1f
        binding.buttonsTwoRow.visibility = View.VISIBLE

        val isLocalZip = File(filePath).name == "local_update.zip"
        val displayTitle = info?.romName?.ifBlank { null }
            ?: if (version.startsWith("OneROM", ignoreCase = true)) version else "OneROM $version"
        binding.tvMainOneui.text = displayTitle
        binding.updateTitle.setText(R.string.install_confirm_title_fota)
        binding.tvMainBody.setText(R.string.install_confirm_body_phone)
        binding.changelogBody.text = info?.changelogMd?.ifBlank { getString(R.string.last_update_no_info) }
            ?: getString(R.string.last_update_no_info)
        val fileBytes = File(filePath).takeIf { it.exists() }?.length() ?: 0L
        val fileSizeText = info?.fileSize?.ifBlank { null }
            ?: if (fileBytes > 0L) android.text.format.Formatter.formatShortFileSize(this, fileBytes) else ""
        val channelTag = info?.detectedChannelLabel() ?: if (isLocalZip && Regex("""-r\d+|test|staging""", RegexOption.IGNORE_CASE).containsMatchIn(version)) "Staging" else ""
        binding.updateMeta.text = buildString {
            append("${getString(R.string.label_installed_version)}: $version")
            if (channelTag.isNotBlank() && channelTag != "Release") append("\nChannel: $channelTag")
            if (fileSizeText.isNotBlank()) append("\n${getString(R.string.label_size, fileSizeText)}")
            val buildDate = info?.romDate.orEmpty()
            if (buildDate.isNotBlank()) append("\n${getString(R.string.label_build_date)}: $buildDate")
        }

        binding.cautionSection.visibility = View.VISIBLE
        val cautionLines = listOf(
            getString(R.string.caution_not_use_phone_emergency),
            getString(R.string.caution_settings_may_change),
            getString(R.string.caution_back_up_data)
        ).filter { it.isNotBlank() }
        val joined = cautionLines.joinToString("\n")
        val spannable = android.text.SpannableString(joined)
        var start = 0
        for (line in cautionLines) {
            val end = start + line.length
            spannable.setSpan(
                object : android.text.style.LeadingMarginSpan {
                    private var margin = 0
                    private fun ensureMargin(p: android.graphics.Paint) {
                        if (margin <= 0) margin = kotlin.math.ceil(p.measureText("\u2022 ").toDouble()).toInt()
                    }
                    override fun getLeadingMargin(first: Boolean): Int {
                        ensureMargin(binding.cautionBody.paint)
                        return margin
                    }
                    override fun drawLeadingMargin(
                        c: android.graphics.Canvas,
                        p: android.graphics.Paint,
                        x: Int,
                        dir: Int,
                        top: Int,
                        baseline: Int,
                        bottom: Int,
                        text: CharSequence,
                        s: Int,
                        e: Int,
                        first: Boolean,
                        layout: android.text.Layout
                    ) {
                        if ((text as android.text.Spanned).getSpanStart(this) == s) {
                            ensureMargin(p)
                            val oldStyle = p.style
                            p.style = android.graphics.Paint.Style.FILL
                            c.drawText("\u2022", x.toFloat(), baseline.toFloat(), p)
                            p.style = oldStyle
                        }
                    }
                },
                start,
                end,
                android.text.Spanned.SPAN_EXCLUSIVE_EXCLUSIVE
            )
            start = end + 1
        }
        binding.cautionBody.text = spannable

        binding.btnLater.setText(R.string.btn_delete)
        binding.btnLater.setOnClickListener {
            File(filePath).delete()
            prefs.downloadedZipPath = null
            prefs.downloadedVersion = null
            prefs.downloadedFromBuild = null
            SystemUtils.syncOtaBadge(this, "none", "")
            OtaDownloadService.resetState()
            setupStartScreen()
        }

        binding.btnDownloadNow.setText(R.string.btn_install)
        binding.btnDownloadNow.setOnClickListener { confirmAndInstall(filePath) }
    }

    private fun confirmAndInstall(zipPath: String) {
        if (!hasRoot) {
            AlertDialog.Builder(this)
                .setTitle(R.string.install_confirm_title)
                .setMessage(R.string.install_no_root)
                .setPositiveButton(android.R.string.ok, null)
                .show()
            return
        }
        AlertDialog.Builder(this)
            .setTitle(R.string.install_confirm_title)
            .setMessage(getString(R.string.install_confirm_msg, zipPath))
            .setNegativeButton(R.string.btn_cancel, null)
            .setPositiveButton(R.string.btn_install) { _, _ ->
                prefs.lastInstallTriggerTimeMs = System.currentTimeMillis()
                prefs.lastInstallTriggerFromVersion = SystemUtils.getInstalledVersion()
                // Clear ready-to-install state before rebooting to recovery so the next boot starts clean
                prefs.downloadedZipPath = null
                prefs.downloadedVersion = null
                prefs.downloadedFromBuild = null
                SystemUtils.syncOtaBadge(this, "none", "")
                OtaDownloadService.resetState()
                lifecycleScope.launch(Dispatchers.IO) {
                    val themePath = runCatching {
                        val out = File(cacheDir, "twrp_ota_ui.zip")
                        assets.open("twrp_ota_ui.zip").use { input ->
                            out.outputStream().use { output -> input.copyTo(output) }
                        }
                        out.absolutePath
                    }.getOrNull()
                    RootUtils.installOtaViaRecovery(zipPath, themePath)
                }
            }
            .show()
    }

    private fun getDisplayName(uri: Uri): String? {
        return contentResolver.query(uri, arrayOf(android.provider.OpenableColumns.DISPLAY_NAME), null, null, null)?.use { c ->
            if (c.moveToFirst()) c.getString(0) else null
        }
    }

    private fun validateLocalOtaZip(zipFile: File, displayName: String?): Pair<String?, String?> {
        return try {
            java.util.zip.ZipFile(zipFile).use { zf ->
                val hasUpdaterBinary = zf.getEntry("META-INF/com/google/android/update-binary") != null
                if (!hasUpdaterBinary) {
                    return null to getString(R.string.local_zip_not_ota)
                }

                fun readProps(entryName: String): Map<String, String> {
                    val entry = zf.getEntry(entryName) ?: return emptyMap()
                    return zf.getInputStream(entry).bufferedReader().useLines { lines ->
                        lines.mapNotNull { line ->
                            val idx = line.indexOf('=')
                            if (idx > 0) line.substring(0, idx).trim() to line.substring(idx + 1).trim() else null
                        }.toMap()
                    }
                }

                val buildInfo = readProps("build_info.txt")
                val metadata = readProps("META-INF/com/android/metadata")

                val currentDevice = SystemUtils.getDeviceCodename()
                val zipDevice = buildInfo["device"].orEmpty().ifBlank { metadata["pre-device"].orEmpty() }
                if (zipDevice.isNotBlank() && !zipDevice.equals(currentDevice, ignoreCase = true)) {
                    return null to getString(R.string.local_zip_wrong_device, zipDevice, currentDevice)
                }

                val installedVersion = SystemUtils.getInstalledVersion()
                val installedTs = SystemUtils.getSystemProperty("ro.unica.timestamp")
                    .ifEmpty { SystemUtils.getSystemProperty("ro.build.date.utc") }

                val incTs = buildInfo["incremental"].orEmpty()
                if (incTs.isNotBlank() && !incTs.equals("false", ignoreCase = true) && installedTs.isNotBlank() && incTs != installedTs) {
                    return null to getString(R.string.local_zip_wrong_base, installedVersion)
                }

                val name = displayName.orEmpty().trim()
                val versionPattern = Regex("""^OneROM_Zeta_(\d+\.\d+\.\d+-[0-9a-fA-F]+)-(\d+\.\d+\.\d+-[0-9a-fA-F]+)(?:-sign)?\.zip$""", RegexOption.IGNORE_CASE)
                val match = versionPattern.matchEntire(name)
                if (match != null) {
                    val expectedSource = match.groupValues[1]
                    if (!expectedSource.equals(installedVersion, ignoreCase = true)) {
                        return null to getString(R.string.local_zip_wrong_base, installedVersion)
                    }
                }

                val detectedVersion = buildInfo["version"]?.takeIf { it.isNotBlank() }
                    ?: match?.groupValues?.getOrNull(2)
                    ?: "Local ZIP"
                detectedVersion to null
            }
        } catch (_: Exception) {
            null to getString(R.string.local_zip_not_ota)
        }
    }

    private fun importLocalZip(uri: Uri) {
        setCheckingState(true)
        animateBodyMessage(getString(R.string.local_import_copying))

        lifecycleScope.launch(Dispatchers.IO) {
            var target: File? = null
            try {
                val displayName = getDisplayName(uri)
                val outDir = SystemUtils.getDownloadDir(this@MainActivity)
                target = File(outDir, "local_update.zip")
                contentResolver.openInputStream(uri)?.use { input ->
                    java.io.BufferedOutputStream(FileOutputStream(target), 512 * 1024).use { output ->
                        input.copyTo(output, 262_144)
                    }
                } ?: throw IllegalStateException("Cannot open URI")

                val (detectedVersion, errorMsg) = validateLocalOtaZip(target, displayName)
                if (errorMsg != null || detectedVersion == null) {
                    target.delete()
                    withContext(Dispatchers.Main) {
                        setCheckingState(false)
                        setupStartScreen()
                        AlertDialog.Builder(this@MainActivity)
                            .setTitle(R.string.local_zip_incompatible_title)
                            .setMessage(errorMsg ?: getString(R.string.local_zip_not_ota))
                            .setPositiveButton(android.R.string.ok, null)
                            .show()
                    }
                    return@launch
                }

                // Look up matching version changelog in the OneROM manifest (if reachable)
                val device = SystemUtils.getDeviceCodename()
                val matched = runCatching {
                    val urls = listOf(
                        prefs.resolveReleaseJsonUrl(device),
                        prefs.resolvePreReleaseJsonUrl(device),
                    )
                    var found: RomUpdateInfo? = null
                    for (u in urls) {
                        val body = runCatching { fetchManifestRaw(u) }.getOrNull() ?: continue
                        found = RomUpdateInfo.findInstalledEntry(body, detectedVersion)
                        if (found != null) break
                    }
                    found
                }.getOrNull()
                if (matched != null) {
                    activeUpdateInfo = matched
                    prefs.savePendingUpdateInfo(matched)
                    if (matched.bannerImg.isNotBlank()) {
                        BannerLoader.loadBitmap(this@MainActivity, matched.bannerImg)
                    }
                } else {
                    activeUpdateInfo = null
                }

                prefs.downloadedZipPath = target.absolutePath
                prefs.downloadedVersion = detectedVersion
                prefs.downloadedFromBuild = "${SystemUtils.getInstalledVersion()}|${Build.FINGERPRINT}"
                withContext(Dispatchers.Main) {
                    setCheckingState(false)
                    renderReadyToInstall(target.absolutePath, detectedVersion)
                }
            } catch (e: Exception) {
                target?.delete()
                withContext(Dispatchers.Main) {
                    setCheckingState(false)
                    binding.btnPrimary.setText(R.string.btn_check)
                    binding.btnPrimary.setOnClickListener { checkForUpdates() }
                    animateBodyMessage(e.message ?: "Import failed")
                }
            }
        }
    }

    private fun fetchManifestRaw(targetUrl: String): String {
        var conn: HttpURLConnection? = null
        return try {
            conn = SystemUtils.openHttpConnectionWithRedirects(targetUrl, 10_000, 10_000)
            if (conn.responseCode !in 200..299) {
                throw IllegalStateException("HTTP ${conn.responseCode}")
            }
            val rawBody = conn.inputStream.bufferedReader().use { it.readText() }
            prefs.decodeManifestBody(rawBody)
        } finally {
            conn?.disconnect()
        }
    }

    private fun fetchAppUpdateSafe(): AppUpdateInfo? {
        var conn: HttpURLConnection? = null
        return try {
            val checkUrl = "${PrefManager.DEFAULT_APP_UPDATE_URL}?t=${System.currentTimeMillis()}"
            conn = SystemUtils.openHttpConnectionWithRedirects(checkUrl, 10_000, 10_000)
            if (conn.responseCode !in 200..299) return null
            val raw = conn.inputStream.bufferedReader().use { it.readText() }
            AppUpdateInfo.fromJson(raw)
        } catch (e: Exception) {
            android.util.Log.w("OneROMUpdater", "App update check failed", e)
            null
            }
    }

    private fun showAppUpdateDialog(appUpdate: AppUpdateInfo, onLater: (() -> Unit)? = null) {
        val versionLabel = appUpdate.versionName.ifBlank { appUpdate.versionCode.toString() }
        val message = buildString {
            append(getString(R.string.app_update_message))
            if (appUpdate.changelog.isNotBlank()) {
                append("\n\n")
                append(appUpdate.changelog)
            }
        }
        AlertDialog.Builder(this)
            .setTitle(getString(R.string.app_update_title, versionLabel))
            .setMessage(message)
            .setPositiveButton(R.string.app_update_btn_update) { _, _ ->
                downloadAndInstallAppUpdate(appUpdate)
            }
            .setNegativeButton(R.string.btn_later) { _, _ ->
                onLater?.invoke()
            }
            .setOnCancelListener {
                onLater?.invoke()
            }
            .show()
    }

    private fun downloadAndInstallAppUpdate(appUpdate: AppUpdateInfo) {
        if (!hasRoot && !packageManager.canRequestPackageInstalls()) {
            Toast.makeText(this, R.string.app_update_install_permission, Toast.LENGTH_LONG).show()
            startActivity(
                Intent(
                    Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                    Uri.parse("package:$packageName")
                )
            )
            return
        }

        Toast.makeText(this, R.string.app_update_downloading, Toast.LENGTH_SHORT).show()
        lifecycleScope.launch(Dispatchers.IO) {
            var conn: HttpURLConnection? = null
            try {
                val updatesDir = File(cacheDir, "updates").apply { mkdirs() }
                val apkFile = File(updatesDir, "OneROMUpdater.apk")
                val tmpFile = File(updatesDir, "OneROMUpdater.apk.tmp")

                val sep = if ("?" in appUpdate.downloadUrl) "&" else "?"
                var lastDlError: Exception? = null
                var downloadedOk = false
                for (attempt in 1..3) {
                    try {
                        tmpFile.delete()
                        conn?.disconnect()
                        conn = SystemUtils.openHttpConnectionWithRedirects(
                            "${appUpdate.downloadUrl}${sep}t=${System.currentTimeMillis()}",
                            20_000,
                            60_000,
                            extraHeaders = mapOf("Accept-Encoding" to "identity", "Connection" to "close"),
                        )
                        if (conn.responseCode !in 200..299) {
                            throw IllegalStateException("HTTP ${conn.responseCode}")
                        }
                        conn.inputStream.use { input ->
                            tmpFile.outputStream().use { output ->
                                input.copyTo(output)
                            }
                        }
                        downloadedOk = true
                        break
                    } catch (e: Exception) {
                        lastDlError = e
                        if (attempt < 3) Thread.sleep(1_200L * attempt)
                    }
                }
                if (!downloadedOk) {
                    throw (lastDlError ?: IllegalStateException("Download failed"))
                }
                if (appUpdate.sha256.isNotBlank()) {
                    val digest = MessageDigest.getInstance("SHA-256")
                    tmpFile.inputStream().use { input ->
                        val buf = ByteArray(8192)
                        while (true) {
                            val read = input.read(buf)
                            if (read <= 0) break
                            digest.update(buf, 0, read)
                        }
                    }
                    val actual = digest.digest().joinToString("") { "%02x".format(it) }
                    if (!actual.equals(appUpdate.sha256, ignoreCase = true)) {
                        tmpFile.delete()
                        throw IllegalStateException("SHA-256 mismatch")
                    }
                }
                if (apkFile.exists()) apkFile.delete()
                tmpFile.renameTo(apkFile)

                val rootAvailable = RootUtils.isRootAvailable()
                hasRoot = rootAvailable
                if (rootAvailable) {
                    withContext(Dispatchers.Main) {
                        Toast.makeText(this@MainActivity, R.string.app_update_installing, Toast.LENGTH_SHORT).show()
                    }
                    val ok = RootUtils.installApkViaRoot(
                        apkFile.absolutePath,
                        "${BuildConfig.APPLICATION_ID}/${MainActivity::class.java.name}"
                    )
                    if (!ok) {
                        throw IllegalStateException("Root install failed")
                    }
                } else {
                    val apkUri = FileProvider.getUriForFile(
                        this@MainActivity,
                        "${BuildConfig.APPLICATION_ID}.fileprovider",
                        apkFile
                    )
                    val installIntent = Intent(Intent.ACTION_VIEW).apply {
                        setDataAndType(apkUri, "application/vnd.android.package-archive")
                        addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_GRANT_READ_URI_PERMISSION)
                    }
                    withContext(Dispatchers.Main) {
                        startActivity(installIntent)
                    }
                }
            } catch (e: Exception) {
                withContext(Dispatchers.Main) {
                    Toast.makeText(
                        this@MainActivity,
                        "${getString(R.string.app_update_failed)}: ${e.message ?: "error"}",
                        Toast.LENGTH_LONG
                    ).show()
                }
            }
        }
    }

    companion object {
        const val EXTRA_DEBUG_DOWNLOAD_UI_TEST = "extra_debug_download_ui_test"
        const val EXTRA_SHOW_PENDING_UPDATE = "extra_show_pending_update"
    }
}
