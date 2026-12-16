# OneROM Zeta 9.5 Known Issues & Bug Tracker

This document tracks issues needing verification on the current testing build
of **OneROM Zeta 9.5** for the Exynos Galaxy S10 (`beyond1lte`) and Galaxy S10+
(`beyond2lte`). An item remains here until it has been verified on hardware;
do not assume a note from an older beta applies to a current package.

---

## Active Known Issues

### 1. Bluetooth Media Audio (A2DP)
- **Status:** Needs hardware revalidation on the current build.
- **Symptom:** Bluetooth devices (such as Galaxy Buds, wireless headphones, and car kits) pair and maintain connection, but media audio does not route through the Bluetooth sink and plays through device speakers or remains silent. Calls and general connectivity work.
- **Technical Detail:** The Exynos 9820 platform uses legacy Bluetooth audio routing, while Android 17 QPR2 / One UI 9.5 expects newer offload HAL definitions. Report whether media routing succeeds after a clean flash, including the headset or car-kit model.

### 2. General Performance / Lag
- **Status:** Needs hardware revalidation on the current build.
- **Symptom:** Reduced UI smoothness and occasional lag compared to stable builds.
- **Technical Detail:** Include the affected app, refresh-rate setting, thermal state, and a short reproduction path in the report.

### 3. One UI 9.5 Stock Camera
- **Status:** Adapted from the One UI 9.5 donor; edge cases need hardware revalidation.
- **Symptom:** Minor camera edge-case bugs may occur while adaptation continues.

---

## Reporting Bugs

When reporting a new bug or unexpected behavior, provide:
1. Exact device model (`SM-G973F`, `SM-G973N`, `SM-G975F`, `SM-G975N`).
2. Exact ROM build date and package name.
3. Confirmation of clean flash (all bug reports require a clean installation on 13 GB repartitioned system storage).
4. Clear step-by-step reproduction instructions.
5. Logcat and crash dump attachments:
   ```bash
   adb logcat -d > logcat.txt
   adb shell dumpsys dropbox --print system_app_crash system_app_native_crash system_app_anr > crash_dumps.txt
   ```

