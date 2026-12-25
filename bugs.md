# OneROM Zeta 9.5 Known Issues & Bug Tracker

This document tracks known issues for **OneROM Zeta 9.5.0.4 (Build `9.5.0.4-r7` — One UI 9.5 Beta 4)** on the Exynos Galaxy S10 (`beyond1lte`) and Galaxy S10+ (`beyond2lte`).

---

## Active Known Issues (`9.5.0.4-r7`)

### 1. 0.5x Ultrawide Camera Capture
- **Status:** Open (confirmed on `beyond1lte`).
- **Symptom:** Taking a photo with the 0.5x ultrawide lens fails after capture with `Camera failed`.
- **Technical Detail:** `AutoBeautyPhotoMaker` sends `runningPhysicalId=50` (`CAM(4)`, native `4608x3456`) with `mode=LLHDR_MERGE_LZT(0x1E)`, `resultFormat=JPEG_R`, and `resultSize=4032x3024`. `ExynosCameraNode` rejects all 5 frames on `[CAM(4)][REPROCESSING_MCSC_CAPTURE_YUV_1]` with `ret(-22)` (`-EINVAL`) on buffer length `18289152` (`4032 x 3024 x 1.5`), then `m_waitShotDone` times out.

### 2. Screen Mode Advanced Sliders (Vivid)
- **Status:** Open (reported on `beyond2lte`).
- **Symptom:** Switching Screen Modes (**Vivid**, **Natural**, **Basic**, **AMOLED Photo/Cinema**) and **Eye Comfort Shield** works, but the advanced color sliders under Vivid mode do not apply properly yet.

### 3. Bluetooth Media Audio (A2DP)
- **Status:** Open.
- **Symptom:** Bluetooth devices (wireless headphones, earbuds, car kits) pair and stay connected, but media audio still routes through the phone speaker instead of the Bluetooth sink. Calls and basic connectivity work.
- **Technical Detail:** Legacy Exynos 9820 Bluetooth audio routing vs Android 17 QPR2 / One UI 9.5 offload HAL expectations.

### 4. Built-in Screen Recording
- **Status:** Open.
- **Symptom:** Recording crashes after approximately 4 seconds and saves a corrupted video (recordings under 4 seconds report no data). `scrcpy` screen mirroring works.

### 5. Customization Service (Runestone)
- **Status:** Open.
- **Symptom:** Fails Runestone authentication due to an empty certificate chain on an unlocked bootloader.

---

## Notes
- **OTA Update Overlay:** The custom 30 FPS animated TWRP flashing screen is still **WiP**.
- **Dirty Flashing:** Supported when upgrading from older OneROM Zeta 9.5 builds.

## Recently Fixed in `9.5.0.4-r7`
- **Eye Comfort Shield & Screen Mode:** Bridged `blue_light_filter`, `blue_light_filter_opacity`, and `screen_mode_setting` directly to DDI mDNIe inside `SemMdnieManagerService` (`services.jar`).
- **Fullscreen AOD:** Restored (`SEC_FLOATING_FEATURE_LCD_CONFIG_AOD_FULLSCREEN=1`) while keeping `AOD_REFRESH_RATE=1` and `DOZE_AP_SLEEP=TRUE`.
- **One UI Home Animation Choppiness / Crashes:** Defaulted `debug.hwui.renderer=skiagl` and `ro.hwui.use_vulkan=false` (matching `skiaglthreaded`), disabled ADPF hint manager on Linux 4.14, and set `debug.sf.latch_unsignaled=0` and `debug.sf.disable_backpressure=0`.
- **Foreground CPU & Init Tuning:** Split `onerom-updater-su.sh` out of `s10-user-defaults.rc` so Android `init` executes `foreground-boost` cpuset, ADPF disable, GPU clock ownership, and EMS/devfreq tuning cleanly.
- **Mobile Hotspot over Wi-Fi Sharing:** Confirmed working on both `beyond1lte` (S10) and `beyond2lte` (S10+).

---

## Reporting Bugs

When reporting a new bug or unexpected behavior, provide:
1. Exact device model (`SM-G973F`, `SM-G973N`, `SM-G975F`, `SM-G975N`).
2. Exact ROM version, build date, and package name (e.g. `OneROM Zeta 9.5.0.4-r7`, `20261225`).
3. Whether you clean flashed or dirty flashed (13 GB repartitioned system required for clean installs).
4. Clear step-by-step reproduction instructions.
5. Logcat and crash dump attachments:
   ```bash
   adb logcat -d > logcat.txt
   adb shell dumpsys dropbox --print system_app_crash system_app_native_crash system_app_anr > crash_dumps.txt
   ```
