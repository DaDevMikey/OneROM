# OneROM Changelog

# 9.5.0.4-r5 (Zeta - Public Beta 4)
All changes since **9.5.0.3**:
- Base & Firmware:
  - Rebased onto Galaxy S26 Ultra One UI 9.5 Beta 4 donor firmware (`SM-S948B / S948BXXU7ZZLF`, Android 17 QPR2).
  - Fixed CSC version reporting (`S948BOXM7ZZLF` / `SAOMC_SM-S948B`).
  - Backported `SoftwareInfoBannerPreferenceController$1` `IllegalAccessError` fix and restored `super_night.mpi.v2` Night mode rear/zoom camera features from `OneROM_next`.
- Software Update & Custom OTA Experience:
  - Replaced stock `FotaAgent` flow with integrated **OneROM Software update (`1.0.77`)** as a privileged system app (allowlisted in `allowed-system-preload-apps.xml` + `preinstalled-packages-com.monsterrom.updater.xml` so it appears cleanly on fresh installs with automatic KernelSU-Next root and `WRITE_SETTINGS` access).
  - Default channel set to **Release**; renamed Test channel to **Staging** in both app and manifests.
  - Added live download speed, ETA, Pause/Resume race-condition fix, mid-download Cancel reset with immediate `.part`/`.zip` cleanup, **Redownload and install** under Last update, offline popup with auto-check on reconnect, and in-app self-updates via About.
  - Added persistent on-device build/patch cache (`getEffectiveVersion()`) with `Long`-safe monotonic revision comparison (`-rN`), `min_rom_version` / `min_app_version_code` gating, and no fallback to older builds when a manifest URL is blank.
  - Added **30 FPS animated OTA-only TWRP screen** built from the native OneROM boot animation (all 36 frames for the `OneROM` pill + Galaxy AI stars and the animated bottom ocean wave footer), sleek single One UI 9.5 progress bar with 30 FPS shimmer overlay, `Installing update...` / `Starting update...` status strings, and custom `Update complete` / `Rebooting...` screen.
  - Automatic **OneROM `Entering recovery...` TWRP splash** patching on install (preserves kernel, dtbo, and TWRP; removes TeamWin/eromxt splash) via `patch_twrp_splash.sh` + bundled `magiskboot`.
  - Added `BOOT_COMPLETED` post-update receiver checking and deleting `/cache/onerom_status.flag` and posting a high-priority English notification with **View changelog**.
  - Fixed TWRP flashing hang caused by `system.new.dat.br` exceeding 4 GiB by switching to brotli quality 8 with a hard `< 4 GiB` build-time guard, fixed the system capacity check syntax in `updater-script`, and removed the stray `set_progress(0)` reset before boot/kernel flashing.
- Stability & Crash Fixes:
  - Disabled ART userfaultfd GC (`ro.dalvik.vm.enable_uffd_gc=false`) to prevent `HeapTaskDaemon` `SIGABRT` (`fastSubstring`) random crashes on Linux `4.14.356+`.
  - Disabled HWC virtual display (`debug.sf.enable_hwc_vds=0`) so `scrcpy` mirroring works and screenshots no longer crash apps or the device.
  - Fixed S10+ `vendor.samsung.hardware.snap-service` `SIGABRT` (`libImageTagger.camera.samsung.so`).
- Performance & Optimizations:
  - Enabled threaded Skia GL RenderEngine (`debug.renderengine.backend=skiaglthreaded`).
  - Enabled FUSE passthrough (`persist.sys.fuse.passthrough.enable=true`).
  - Disabled background Perfetto tracing (`persist.traced.enable=0`, `persist.traced_perf.enable=0`).
  - Switched `pm.dexopt` defaults to `speed-profile` (`shared=speed`).
- Display & UI:
  - Expanded Bixby key actions: Trigger mode (`Always`, `Screen on only`, `Unlocked only`), `Mute / Vibrate / Sound`, `Mute / Sound toggle`, `Modes and Routines`, and `Custom app` picker.
  - Upgraded animated bootanimation to **1080p (`1080x2280`)** with calm ArtisanROM-style layered silk waves, neon `OneROM` logo, animated Galaxy AI sparkles, and `Powered by: DaManMikey`.
  - Fixed **Quick Reboot** crash in OneROM Settings (`ctl.restart zygote` instead of unsupported `userspace` reboot).
  - Allowlisted `MotionPhoto.apk` in `S10AppCodeOverrides`.
  - Made the **Beta build** warning banner clickable to display Known Beta Bugs.
  - Lowered `status_bar_camera_top_margin` and tightened cutout padding on `beyond1lte` and `beyond2lte`.
  - Added animated Galaxy AI sparkle inside the `OneROM` banner in Software information and OneROM Settings (`rom_logo_anim.webp`), and made OneROM Settings read `ro.unica.version` dynamically.
  - Removed duplicate `OneROM Updates` row, Advanced reboot options, and Developer options from OneROM Settings main screen.
- Kernel & Connectivity:
  - Upgraded `OneKERNEL+-9.5` to Linux **`4.14.357` LTS** with **Multi-Gen LRU (MGLRU v13)**, KernelSU-Next `v3.4.2` (`33355-5 / UAPI 5`), and `ocfs2`/`ima`/`inet_defrag` security fixes (kernel work credited to AaronB / `aaronthetechie1`).
  - Set default CPU governor to **`performance`** (via kernel defconfig + `s10-user-defaults.rc`) along with `deadline` I/O scheduler, `fq_codel` qdisc, `CONFIG_F2FS_UNFAIR_RWSEM`, and VM tuning (`swappiness=60`, `dirty_background_ratio=5`, `dirty_ratio=15`).
  - Fixed power-off auto-reboot (`CLUSTER0_WDTRESET`) in `drivers/cpufreq/exynos-acme.c` (`__exynos_cpufreq_suspend()`).
  - Ported `CONFIG_MAX86915_POWERSHARE_LED` rear RGB LED (`hrm_rainbow` sysfs) driver (credit: `siliconKRNL` via `Exynoobs_crew`) and `exynos_tmu` DTS temperature override support (credit: `FelcoX`).
  - Fixed Mobile Hotspot over Wi-Fi sharing on **both `beyond1lte` (S10) and `beyond2lte` (S10+)** (`dnsmasq` pidfile + `netd` `posix_spawn` flags for Linux 4.14).
  - Added `Hardware` category in **OneROM Settings** containing Bixby key customization and **Rear RGB LED** controls (enable, effect mode, brightness, speed, saturation via SELinux-safe init triggers).
  - Integrated `knoxpatch` (`KnoxPatchHooks`, ICD/SAK/DRK/StorageManagerService/KmxService bypasses), `pif` (`PlayIntegrityHooks`), and `keybox` (`KeyboxImitationHooks`) from MonsterROM / UN1CA to fix Samsung Health and enable Play Integrity spoofing.
  - Granted Samsung Health sensor permissions declaratively via `default-permissions-shealth.xml` and added `/dev/jsqz`, `stune`, `cpuset/sf`, and `zram0` tuning in `s10-user-defaults.rc`.
- Build System & Repository:
  - Added Smart Build (`--smart-build` / `--keep-smart-build-files`) and automatic Debug/Beta/Unofficial build warnings in OneROM Settings.
  - Added `*.img binary` and `*.zip binary` rules to `.gitattributes` and cleaned up repo language classification.
  - Added `d8` Android SDK build-tools fallback and `WallpaperTilt` null guard.
- Known Issues / In Progress:
  - Eye Comfort Shield still does not tint the display on Exynos 9820.
  - Built-in Screen Recording crashes after ~4s and saves a corrupted file (recordings under 4s report no data); `scrcpy` mirroring works.
  - Bluetooth A2DP media audio still routes through the phone speaker (waiting on S24 FE One UI 9.5 donor base).
  - Customization Service (`com.samsung.android.rubin.app`) fails Runestone server authentication (empty certificate chain on unlocked bootloader).

# 9.5.0.3 (Zeta)
- Base & Firmware:
  - Rebased onto Galaxy S26 Ultra One UI 9.5 Beta 3 donor firmware (`SM-S948B / S948BXXU7ZZLC`, Android 17 QPR2).
  - Updated `patch_bluetooth_apex.py` and `0001-Preserve-forced-display-size.patch` for `S948BXXU7ZZLC`, and added `services.jar` dex overflow handling.
  - Fixed MTP & USB gadget initialization (`init.s10-debug.rc`).
  - Fixed CoverAuto wake/sleep (`hall.idc` in `/system/usr/idc` and `/vendor/usr/idc`).
- Settings & UI:
  - Restored Battery Health availability in Settings (`BatteryRegulatoryPreferenceController`).
  - Fixed About phone "Looking for something else?" relative links (`Software update` and `Reset`).
  - Split Developer options in OneROM Settings -> System into a dual-target `SecSwitchPreferenceScreen` (toggle + shortcut).
  - Added KernelSU version (`3.4.2 (uapi 5)`) to the ROM information / changelog dialog and bumped version to `9.5.0.3`.
- Performance:
  - Added `debug.sf.latch_unsignaled=1` alongside 60Hz SurfaceFlinger lock and triple buffering to prevent frame skips/stalls during animations.

# 9.5.0.2 (Zeta)
- Base Update:
  - Rebased onto Galaxy S26 Ultra One UI 9.5 Beta 3 donor firmware (`SM-S948B / S948BXXU7ZZLC`, Android 17 QPR2).
  - Updated global ROM version to `9.5.0.2` and branding to `OneKernel-9.5`.
- System & Security Fixes:
  - Disabled `KnoxGuardService` and stubbed `LockSettingsService.setKnoxGuard` to prevent false "device locked by provider" lockouts.
  - Updated `patch_bluetooth_apex.py`, `patch_video_bufferqueue.py`, `patch_sdhms.py`, and `Preserve-forced-display-size.patch` for `S948BXXU7ZZLC`.
  - Increased `BROTLI_QUALITY` to `7` in `build_flashable_zip.sh` so `system.new.dat.br` stays under 4 GiB for clean TWRP flashing.
- Biometrics & SystemUI Fixes:
  - Fixed `SystemUI` `VerifyError` in `Load-punch-hole-animation-from-override-files.patch`.
  - Added `S10FaceHal` reconnect fallback in `FaceProvider.getHalInstance()` and updated `BiometricSetting` vendorCode 16 patch for `ZZKU`.
- Camera Fixes:
  - Restored `ZZKU` `SamsungCamera.apk` (`17.5.00.80`), patched `Node.dummyInitialize()` to prevent `LlHdrDummyNode` `IllegalStateException`, and dropped `hifills.mpi.v1` / `super_night.mpi.v2` from `sff.sh` to fix `PostProcessThread` hangs and Night mode crashes.
  - Shifted `SamsungCamera` top quick-settings bar and preview guideline (`QUICK_SETTING_INDICATOR_GUIDE_LINE` and `TOP_GUIDE_LINE` = `0.105`) in `camera-feature.xml` below the S10/S10+ front camera cutout.
- Connectivity & Performance Fixes:
  - Patched `semwifi-service.jar` (`SemSoftApConfiguration` & `SemFrameworkFacade`) in `unica/patches/product_feature/customize.sh` to force single-band SoftAP and disable 6GHz/DualAP, fixing `hostapd` `band=3` Hotspot startup failures on `beyond1lte` and `beyond2lte`.
  - Added `persist.bluetooth.samsung.a2dp_offload.cap=none` in `init.s10-bluetooth-audio.rc` alongside `patch_bluetooth_apex.py` for software A2DP.
  - Locked `SurfaceFlinger` to 60Hz with triple buffering (`ro.surface_flinger.enable_frame_rate_override=false`, `ro.surface_flinger.max_frame_buffer_acquired_buffers=3`) to smooth app open/close gestures and Quick Settings.
- Settings & UI Fixes:
  - Removed stale `ZZKN` smali files from `SecSettings` overrides, resolving crashes in Settings homepage, Display Settings (`SecDisplayUtils`), NFC Settings (`ro.vendor.nfc.info.antpos` check), and Developer Options (`AbstractLogpersistPreferenceController.updateLogpersistValues`).
  - Fixed "Looking for something else?" relative links and search index string IDs in About phone (`SecMyDeviceInfoFragment`).
  - Ensured Software information (`SoftwareInfoSettings`) scrolls to the top on open, dynamically reads `ro.onerom.build_date` for Build date, displays `OneROM Zeta 9.5.0.2` in Build number, and adds a Developer credits/links/PayPal popup (`paypal.me/DaManMikey`) plus a 10-tap **Zeta Nova** Easter Egg on Build date.
  - Added OneROM Settings -> UI toggles for **Status bar Headline pill** (with SystemUI restart confirmation prompt), **Vulkan rendering** (with reboot prompt and `s10-user-defaults.rc` / `vulkan.rc` persistence), **Back light: Torch**, **Red / Green / Blue** heartbeat sensor LEDs, and **Back light: Disco mode**.
- Repository Structure:
  - Reworked `seventeenqpr2` to target One UI 9.5 (`s26u_95_native`) exclusively, flattening `mods_95/` and `s26u_95_native/` overlays into the main tree and removing the `--9.5` flag requirement.

# 9.5.0.1 (Zeta)
- First Public Release of OneROM Zeta 9.5 based on Android 17 QPR2 / One UI 9.5 Beta (Galaxy S26 Ultra SM-S948B / S948BXXU6ZZKN).
- Device Support:
  - Official support for Samsung Galaxy S10 LTE (beyond1lte, SM-G973F/SM-G973N).
  - Official support for Samsung Galaxy S10+ LTE (beyond2lte, SM-G975F/SM-G975N).
- Kernel and Branding:
  - Bundled OneKernel 9.5 based on Creeeeger ExtremeKRNL 4.14.356 (openela-rc1) with CPU/GPU optimizations and integrated KernelSU Next (v3.2.0).
  - Hex-patched and synchronized kernel banners to OneKernel-9.5+.
  - Official ROM codename updated to Zeta across all system properties, recovery, and UI strings.
- Camera Integration:
  - Restored One UI 6 camera (version 14.1.01.17) with full Exynos 9820 HAL and sensor compatibility, eliminating IllegalArgumentException 90500 crashes.
  - S10 and S10+ punch-hole cutout timer animations and face unlocking assets aligned.
- Display and Cutout Geometries:
  - Restored right corner punch-hole cutout geometry via RRO display overlay (config_mainBuiltInDisplayCutout) for S10 and S10+.
  - Fixed status bar padding in SystemUI (IndicatorGardenAlgorithm, IndicatorGardenAlgorithmNoCutout, IndicatorGardenAlgorithmCenterCutout, IndicatorGardenAlgorithmSidelingCenterCutout), preventing status bar icons and clock from overlapping the corner camera.
  - Aligned config_screenBrightnessNits and config_screenBrightnessNitsPrivacy to resolve SystemServer boot phase 500 crash.
  - Disabled unsupported hardware toggles (Privacy Display and Motion Smoothness / 120Hz) in Display Settings via Rune.smali.
- Custom Settings and UI:
  - Restored OneROM Zeta 9.5 banner in Software Information (SoftwareInfoSettings).
  - Added OneROM Zeta 9.5 dialog on double-tapping About Phone (SecTopLevelAboutDevicePreferenceController).
  - Restored Battery Health (BSOH) in Settings -> Battery (BatteryRegulatoryPreferenceController set to AVAILABLE).
  - Native App Lock retained natively in One UI 9.5.
  - Restored custom boot sound (PowerOn.ogg) in /system/media/audio/ui/.
- Platform Architecture:
  - Multi-DEX container disassembly and assembly support in apktool.sh and build_app_code_override.sh for Android 17 ART containers.
  - Donor signature preservation via s10-app-overrides for SecSettings.apk, SystemUI.apk, SettingsProvider.apk, and FotaAgent.apk.

# 9.0.1.1
- Production Release Mode:
  - Transitioned from development debug mode to optimized release build (ro.debuggable=0, persist.service.adb.enable=0, ro.adb.secure=1).
  - Removed early boot debugging service (init.s10-debug.rc) from release packages to preserve default security and standard USB configurations.
- Fixed Settings Search Crash:
  - Resolved SecurityException: uid 10131 does not have android.permission.MANAGE_APP_OPS_MODES in SecSettingsIntelligence by bypassing MessageAppFilter role-grant invocation during live search results aggregation and granting required privapp permissions.
  - Re-enabled policy resource lookup protection in DevicePolicyResourcesUtils, preventing Resources$NotFoundException on missing XML attribute lookups.
- Fixed Developer Options Main Page Misbehavior:
  - Fixed issue where Developer Options appeared enabled on homepage even when toggled off.
  - Eliminated automatic force-enable in DeveloperOptionsPreferenceController constructor and tied homepage availability strictly to DevelopmentSettingsEnabler.isDevelopmentSettingsEnabled.
- Fixed Settings Crash & Freeze with Galaxy Buds:
  - Resolved main-thread binder hang in SapProfile by replacing synchronous getConnectedDevices() with non-blocking list initialization.
  - Prevented showBudsData NullPointerException/ArrayIndexOutOfBoundsException when pairing Galaxy Buds in BudsUniteManagerPreference.
  - Disabled incompatible BudsUniteManager daemon on Exynos 9820 hardware, restoring smooth Bluetooth audio device operation.
  - Resolved SystemUI ANR and termination on Galaxy Buds connection: removed undeclared vendor.samsung.hardware.bluetooth.a2dp and a2dpsink HAL entries from VINTF manifest.xml, eliminating HIDL getService() 1-second infinite retry loop on bt_main_thread.
  - Enforced software A2DP properties (persist.bluetooth.a2dp_offload.disabled=true, ro.bluetooth.a2dp_offload.supported=false, persist.bluetooth.samsung.a2dp_offload.cap=none) across system/product properties and early init triggers.
  - Locked Developer Options A2DP hardware offload switch to disabled state to prevent accidental offload enabling on Exynos 9820.
  - Provided standalone flashable hotfix zip (OneROM_Delta_9.0.1.1_Bluetooth_Buds_Fix.zip) for existing users.
- Fixed S10+ TWRP Installation Size Limit (E1001: Failed to update system image):
  - Streamlined system partition footprint by debloating unneeded heavy background analyzers (MediaSearch, mediacontextanalyzer, BudsUniteManager, and legacy test APKs), bringing total system image size comfortably under the standard 7000 MiB partition boundary.
  - Updated Exynos9820_Repartition.zip with 8000 MiB system partition allocation for future-proof headroom.

# 9.0.1.0
- Merged Galaxy S10+ (`beyond2lte`, SM-G975F/SM-G975N) target support from Rodrigo Brown's `stellarRom`:
  - Full hardware target integration featuring the dual front camera punch-hole cutout (`b2` pill) with native cutout animation assets.
  - Dual front camera (10 MP selfie + 8 MP RGB depth sensor) and triple rear camera configuration in `camera-feature.xml`.
  - Calibrated status bar right cutout padding in SystemUI (`port_statusbar_cutout.py`) so battery, clock, Wi-Fi, and signal icons render cleanly to the left of the wider pill cutout.
  - Virtual vibration and full WQHD+ dynamic display resolution support.
- Platform-Wide Exynos 9820 Performance & Thermal Enhancements (S10 & S10+):
  - Disabled `sead` (Environment Adaptive Display) daemon in package manifest, completely eliminating the ~10/sec background crash loop caused by missing RGB sensor arrays on legacy panels, saving substantial CPU overhead and heat.
  - Fixed SurfaceFlinger GPIS cpuset boost in `task_profiles.json` (`GpisSfCpuset` mapped to cores 0-7), eliminating blur stutter and dropped frames.
  - Enabled Hardware Composer Virtual Display (`debug.sf.enable_hwc_vds=1`) and configured `/dev/jsqz` ueventd permissions for stutter-free screen recording and hardware JPEG encoding.
  - Anti-thrashing LMKD memory tuning (`ro.lmk.thrashing_limit=30`, PSI thresholds) and background DEX2OAT CPU pinning (`0,1,2,3`) for 8 GB RAM longevity.
  - Disabled Android phantom process killer (`persist.sys.fflag.override.settings_enable_monitor_phantom_procs=false`) to prevent aggressive child process termination.
- Fixed Chromium Web Browser Crashes & Website Loading: resolved `ClassNotFoundException` in `ActivityThread.handleCreateService` by intercepting `NativeOnlySandboxedProcessService` instantiation and seamlessly falling back to `SandboxedProcessService`, enabling stable multi-process browsing in Chrome, Samsung Internet, and system WebViews.
- Dual Kernel Lineup Released for both Galaxy S10 (`beyond1lte`) and Galaxy S10+ (`beyond2lte`):
  - `OneKernel 9.0`: Stock frequency profile (2.73 GHz Cheetah M4, 2.31 GHz Cortex-A75, 1.95 GHz Cortex-A55, 702 MHz Mali-G76) for balanced performance and thermal efficiency.
  - `OneKernel+ 9.0`: High-performance overclock profile (3.02 GHz Cheetah M4, 2.40 GHz Cortex-A75, 2.11 GHz Cortex-A55, 806 MHz Mali-G76) for maximum compute throughput.
  - All kernels packaged with KernelSU Next v3.2.0 integration and delivered as flashable TWRP zips.
- Standardized OneROM Build Versioning: adopted consistent 4-part semantic version format `9(One UI major).0(One UI minor).1(OneROM major).0(OneROM minor)` across `build.prop`, `ro.onerom.version`, and Settings Software Information.
- Fixed In-Display Fingerprint Keyguard Overlap: calibrated lockscreen PIN layout (`KeyguardPINView`) to ensure the ultrasonic fingerprint sensor touch area does not overlap the keypad digit '0'.
- Fixed Front Camera Stability: corrected camera cutout protection bounds and hardware ISP stream parameters to prevent preview timeout crashes.
- UI Performance & Frame Pacing Optimizations:
  - Mitigated SurfaceFlinger backpressure (`debug.sf.enable_gl_backpressure=0`, `debug.sf.disable_backpressure=1`, `debug.sf.latch_unsignaled=1`) to eliminate micro-stutters and frame drops.
  - Tuned touch sampling rate (240 Hz) and multi-threaded DEX2OAT compilation parameters.
- Official Signature Verification: restored official build verification status checks (`ro.onerom.official`) while safeguarding release private keys.
- Clarified Good Lock Home Up availability and compatibility guidelines for One UI 9.0 on legacy hardware.

# 9.0
- Upgraded system base to OneROM 9.0 (One UI 8.5 foundation)
- Fixed Settings crash when opening Connections (resolved main-thread hang in TetheringManager by implementing non-blocking restriction checks)
- Fixed Battery & Device Care navigation by restoring SmartManager_v5 (com.samsung.android.lool) as a privileged system package
- Fixed Display Screen Resolution: restored dynamic resolution selector widget (HD+, FHD+, WQHD+) with forced size and density scaling
- Removed obsolete Motion Smoothness setting (Galaxy S10 hardware panel runs natively at 60Hz)
- Lowered status bar offset by calibrating cameraTopMargin for right punch-hole cutout geometry (icons vertically centered with camera)
- Restored device preview graphic in About Phone with offline S10 visual asset fallback
- Integrated official OneKernel v3.2.0+ with KernelSU Next driver and bundled ksud daemon for full root support
- Fixed Bixby hardware button customization: added scancode 703 layout mapping for gpio_keys and routed actions to OneROM action trampoline
- Fixed device codename display in Software Information to properly show beyond1lte instead of ROM codename Delta
- Calibrated touch panel power-on state transitions when waking from deep sleep without fullscreen AOD

# 8.5.0.3 DB
- Fixed front camera cutout animation: calibrated DISPLAY_CUTOUT_ANIMATION_INFO coordinate mapping for Galaxy S10 so the punch hole indicator ring centers directly around the physical camera cutout
- Added GPU overclock support up to 1144 MHz with custom PLL and DVFS voltage tables
- Improved app opening/closing transition smoothness by restoring schedtune cgroup bindings and top-app task boost
- Researched CPU overclock to 3.2 GHz: documented Exynos 9820 hardware and firmware limits (Cheetah M4 PLL and ACPM hardcoded tables capping at 3016 MHz)

# 8.5.0.2 DB
- Fixed the camera closing on launch: /system/etc/floating_feature.xml had no SELinux label, so apps could not read floating features (camera memory level, Smart Manager package, filter provider)
- Restored SELinux labels on /system/build.prop and the hardware key layouts (Generic.kl, Generic_internal.kl, Vendor_0075_Product_0100.kl, Vendor_04e8.kl)
- Fixed Bixby key actions: assistant, camera, flashlight, screenshot and play/pause now work on single, double and long press (actions run through a OneROM trampoline activity registered as a general key customization instead of the XCover-only path)
- Fixed Display > Screen resolution: HD+/FHD+/QHD+ now apply using forced display size and density (the S10 panel exposes a single display mode), and the active resolution is pre-selected
- Restored the Battery entry on the main Settings page (below Display)
- Removed the duplicate Developer options entry from the main Settings page (still available in OneROM Settings)
- Fixed Settings crashing when opening the OneROM guide (bytecode verification error)
- Fixed Settings crashing when enabling the Vulkan renderer or live blur (reboot prompt used removed AlertDialog builder methods)
- Fixed Settings crashing on the Setup Wizard Wi-Fi and Dark mode steps (illegal setTheme override)
- Fixed a background Settings crash from OneROM controllers during settings indexing (isControllable)
- Moved the Status information toggles (IMEI, serial number, phone number, Developer options) from Extra settings to Spoof settings
- In-Settings changelog now lists each change separately, grouped by version
- Fixed stale version strings: build number, ROM version, banner default and backup label now show 8.5.0.2 / OneROM 8.5

# 8.5.0.1 DB
- Upgraded base system firmware to One UI 8.5 (Android 16, S24 FE base S721BXXSCDZF3 / S721BXXSEDZH9)
- Fixed Galaxy S10 status bar right camera cutout padding in SystemUI (IndicatorGardenAlgorithmRightCutout) so battery and signal icons no longer overlap the punch hole
- Fixed SecSettings crashes caused by Android 16 ART DEX container header mismatch (112 vs 120 bytes)
- Fixed Setup Wizard agreement screen blockage, allowing smooth progression through Dark Mode setup to One UI Home launcher
- Fixed Developer options crash caused by register bytecode verification mismatch in AbstractLogpersistPreferenceController
- Fixed UI settings and Extra settings crashes caused by missing DropDownPreference.setEntryValues method and SubSettings AlertDialog theme attribute inflation
- Fixed Settings search query and indexing crash (implemented default concrete handlers for Samsung Cube command methods in BasePreferenceController)
- Added Samsung Native App Lock integration under Settings > Advanced features with full biometric and passcode protection
- Renamed "Customisation hub" to "Extra options" across OneROM Settings and OneROM Guide
- Removed obsolete Always On Display entry from OneROM Guide
- Integrated OneKernel v3.2.0+ (Linux 4.14.356) with KernelSU Next v1.0.9 root and APK v2 signature bypass
- Integrated fixed hardware composer (HWC) and gralloc vendor drivers for Exynos 9820 on Android 16
- Updated Settings branding with OneROM 8.5.0.1 DB banner, developer attribution (@DaManMikey), and accurate build info

# 8.0.1 Public Beta
- Added a native OneROM guide in place of the Remote management shortcut
- Added an in-Settings changelog opened by tapping ROM version
- Added One UI-style three-part ROM versions, beginning with 8.0.1
- Updated the bundled KernelSU Next manager from 3.1.0 to 3.3.0
- Added safe TikTok profile launching for @MikeyDoesTech without crashing Settings when no handler is installed
- Fixed Bixby single, double, and hold actions being blocked while the phone is locked or on AOD
- Fixed the Bixby key mapping used by the gpio_keys input device
- Fixed Software information banner crashes
- Fixed ROM build date and device codename reporting
- Restored single, double, and hold actions on the About phone row
- Restored the Galaxy S10 native AOD path and preserved fingerprint behavior
- Removed the unsupported face recognition HAL experiment
- Added native OneROM privacy controls, backup and restore, Setup Wizard choices, and product/banner customization
- Added OneKernel with KernelSU Next support and a 3.02 GHz CPU frequency table
- OneKernel 3.02 GHz Overclock: M4 Cheetah cores now run at 3.016 GHz
- S-Boot Recovery Bypass: Software reboot to recovery now uses FOTA reset reason to bypass Samsung S-Boot hardware button requirement
- OTA downloads save to /sdcard/OneROMupdates/ for easy access in TWRP recovery
- Added step-by-step manual installation guide inside the updater app
- Banner text uses Samsung native sec font family with weight 600
