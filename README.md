# OneROM Zeta 9.5 (seventeenqpr2)

> [!NOTE]
> **Android 17 QPR2 / One UI 9.5 Beta - Galaxy S26 Ultra donor**
> This branch (`seventeenqpr2`) contains One UI 9.5 ported from the Galaxy S26 Ultra Beta (`SM-S948B / S948BXXU7ZZLC / Android 17 QPR2 / One UI 9.5`).
> Both Galaxy S10 (`beyond1lte`) and Galaxy S10+ (`beyond2lte`) are officially supported and tested on real hardware (camera and core features work, with only a minor false-positive warning remaining on S10+).

OneROM Zeta is a native Samsung One UI 9.5 port for the Exynos Galaxy S10 and
S10+. It combines Galaxy S26 Ultra donor firmware with device-specific Exynos
9820 adaptations.

## Start Here

- **Install the ROM:** follow [Flashing Instructions](#flashing-instructions-from-stock). A clean installation and an F2FS `/data` partition are required.
- **Build the ROM:** follow [Building from Source](#building-from-source). The short path is `./build.sh beyond1lte --release`.
- **Report or check issues:** see [bugs.md](bugs.md). Include your device, package name, clean-flash status, and logs.
- **Make a device or platform change:** use the [repository layout](#repository-layout-seventeenqpr2) to find the correct layer before editing.

---

## Device Catalog

| Device | Platform | Codename | Model Number | Status |
| :--- | :--- | :--- | :--- | :--- |
| **Galaxy S10 LTE** | Exynos 9820 | `beyond1lte` | SM-G973F / SM-G973N | Officially supported (hardware tested) |
| **Galaxy S10+ LTE** | Exynos 9820 | `beyond2lte` | SM-G975F / SM-G975N | Officially supported (hardware tested; minor false-positive warning remaining) |
| **Galaxy S10 5G** | Exynos 9820 | `beyondx` | SM-G977F / SM-G977N | **NOT SUPPORTED** |
| **Galaxy S10e LTE** | Exynos 9820 | `beyond0lte` | SM-G970F / SM-G970N | **NOT SUPPORTED** |

> [!NOTE]
> This release natively supports the Exynos 9820 Galaxy S10 (`beyond1lte`) and Galaxy S10+ (`beyond2lte`). Snapdragon variants and other models (`beyond0lte`, `beyondx`) are not supported by this tree. Contributions are appreciated.

---

## Features

- **Native One UI 9 / Android 17 Stack**:
  - Full Samsung framework, services, and system applications running on the S10 hardware stack.
  - ARM64-only Zygote runtime with isolated 32-bit legacy multimedia / SoundTrigger compatibility.
  - Ultrasonic in-display fingerprint sensor fully functional.
  - 60 Hz display and cutout geometry tailored for the S10 right-side hole-punch display.
  - Extra Dim, AppLock, Samsung Camera, and restored FotaAgent.
- **OneKernel 9.5 Integration**:
  - Based on Creeeeger's overclocked ExtremeKRNL 2.6.5 base (`openela-rc1` 4.14.356).
  - CPU big-cluster overclock up to 3.04 GHz and GPU frequency optimizations.
  - Integrated KernelSU Next legacy root management.
  - Full compatibility with One UI 9.5 / Android 17 QPR2 on Exynos 9820.
  - Kernel source: [OneKernel-9820, onerom-zeta-9.5](https://github.com/DaDevMikey/OneKernel-9820/tree/onerom-zeta-9.5). Its upstream base is [Creeeeger/9820_kernel](https://github.com/Creeeeger/9820_kernel).
- **OneROM Custom Settings & Features**:
  - S10 wallpaper tilt support and a static OneROM boot animation.
  - S10 face unlock compatibility; enrollment and unlock have been tested on an S10.
  - **Static S10 Banner**: High-resolution authentic Galaxy S10 wallpaper banner in `About phone` and `Software information`.
  - **OneROM Settings**: Dedicated portal accessible via `Settings -> Software information -> ROM Settings`.
  - **UI Settings**: Fullscreen AOD toggle (display lockscreen wallpaper on Always On Display), custom device name, custom banner text, and optional Vulkan UI renderer toggle.
  - **Spoof & Privacy Settings**: Masking for IMEI, serial number, and phone number (`********`), with automatic restart directly into `About phone` upon modification.
  - **Multi-User Support**: Full multi-user profiles and guest account management (up to 4 switchable users).
  - **Hardware Bixby Remapping**: Built-in Bixby key action activity.
- **Multimedia & Video Streaming**:
  - Patched `libstagefright.so` FORTIFY buffer check in `ACodec::reconfigEncoder4OtherApps`.
  - Full hardware video encoding support (`scrcpy` display mirroring, native screen recording, VoIP).

---

## Flashing Instructions (From Stock to OneROM)

> [!IMPORTANT]
> **F2FS Userdata Requirement**:
> Android 17 / One UI 9 requires `/data` to be formatted as **F2FS**. Formatting as `ext4` will trigger `rescueparty_by_bootchecker` bootloops.
>
> **Prerequisites & Tooling**:
> Obtain the matching ROM and recovery files from the release's download folder.
> - **TWRP Recovery**: Use the ExtremeROM Nexus Odin pack for your exact model: `G973` for S10 or `G975` for S10+.
> - **Cleaner**: Uses the exact same cleaner script as ExtremeROM Nexus (`Exynos9820_Cleaner.zip`).
> - **Repartitioning**: Uses the slightly modified repartitioner script from ExtremeROM (`Exynos9820_Repartition.zip`).

---

### Step-by-Step Installation Guide (From Stock)

#### Step 1: Unlock Bootloader & Flash TWRP via Odin
1. On your phone running stock firmware, enable **Developer options** and turn on **OEM unlocking**.
2. Power off the device, then hold **Volume Down + Bixby** and connect the USB cable to a PC to enter **Download Mode**.
3. Long-press **Volume Up** to unlock the bootloader (this wipes user data).
4. Boot back into Download Mode (**Volume Down + Bixby + USB**).
5. Open **Odin** on your PC:
   - Untick **Auto Reboot** in Odin Options.
   - Slot the appropriate G973 or G975 TWRP Odin pack into the **AP** slot.
   - Click **Start** to flash TWRP.
6. Force reboot into TWRP immediately: hold **Volume Down + Power**, and as soon as the screen goes black, instantly switch to holding **Volume Up + Bixby + Power** until the TWRP splash screen appears.

#### Step 2: Wipe & Repartition
1. In TWRP, go to **Wipe** -> **Format Data**, type `yes`, and confirm.
2. Flash `Exynos9820_Repartition.zip` (via USB OTG, MicroSD, or `adb sideload`):
   ```bash
   adb sideload Exynos9820_Repartition.zip
   ```
3. Once repartitioning completes, reboot recovery (**Reboot** -> **Recovery**).

#### Step 3: Clean Partitions & Format Data as F2FS
1. In TWRP, flash the cleaner script:
   ```bash
   adb sideload Exynos9820_Cleaner.zip
   ```
2. **Format `/data` as F2FS**:
   - In TWRP GUI: **Wipe** -> **Advanced Wipe** -> Select **Data** -> **Repair or Change File System** -> **Change File System** -> **F2FS** -> Swipe.

#### Step 4: Flash OneROM Zeta 9.5
1. Put TWRP into sideload mode:
   - Tap **Advanced** -> **ADB Sideload** -> Swipe to Start Sideload (or run `adb shell twrp sideload`).
2. Flash the ROM package matching your exact device (`beyond1lte` for S10, `beyond2lte` for S10+):
   ```bash
   adb sideload <matching-ROM-zip>
   ```
3. Once flashing completes successfully, tap **Reboot System**.
   *(First boot takes approximately 2-4 minutes while Android 17 initializes).*

### Release Structure

Each release provides:
- `OneROM_Zeta_<version>_<date>_beyond1lte-sign.zip` — Galaxy S10 (`SM-G973F` / `SM-G973N`)
- `OneROM_Zeta_<version>_<date>_beyond2lte-sign.zip` — Galaxy S10+ (`SM-G975F` / `SM-G975N`)
- `Exynos9820_Repartition.zip` — Partition layout updater (required on first install)
- `Exynos9820_Cleaner.zip` — Pre-flash partition cleaner
- TWRP Odin pack (`G973` / `G975`)

### Troubleshooting TWRP `ERROR: 1`

If TWRP fails with `Updater process ended with ERROR: 1`:
1. **Did not reboot recovery after repartitioning:** You must tap **Reboot -> Recovery** after flashing `Exynos9820_Repartition.zip` so TWRP reloads the new partition table before flashing the ROM.
2. **Wrong device zip or outdated TWRP:** Verify you are flashing `beyond1lte` (S10) or `beyond2lte` (S10+) with the matching `G973`/`G975` TWRP from the release.
3. **Incompatible `/data` or dirty partitions:** Flash `Exynos9820_Repartition.zip` -> **Reboot -> Recovery** -> flash `Exynos9820_Cleaner.zip` -> **Wipe -> Format Data** (`yes`) -> change `/data` filesystem to **F2FS** -> flash the ROM zip.

---

## Building from Source

### Prerequisites

- 64-bit Linux, substantial free disk space, an Internet connection, and
  sudo access for extracting ext4 firmware images.
- Java 17 or 21, Python 3 with `venv`, Go, CMake, Clang, Make, and the
  command-line tools listed in `scripts/utils/build_utils.sh`. On Debian/Ubuntu,
  common packages include `build-essential`, `clang`, `cmake`, `openjdk-17-jdk`,
  `python3-venv`, `golang`, `git`, `curl`, `p7zip-full`, `brotli`, `lz4`,
  `zstd`, `pcre2-utils`, `protobuf-compiler`, `attr`, `zip`, and `unzip`.
  The external tools also need their native build dependencies. Tool and Gradle
  dependency downloads occur during the first build.
- Obtain Samsung Odin firmware independently and in accordance with its
  license. The required donor is **SM-S948B OXM S948BXXU7ZZLC** (full donor
  Odin package: `AP_S948BXXU7ZZLC...`, `BL_S948BXXU7ZZLC...`,
  `CSC_OXM_S948BOXM7ZZLC...`), available at
  [gofile.io/d/Mk9Xa87q](https://gofile.io/d/Mk9Xa87q). Keep the three `.tar.md5` files together in
  one directory. The donor firmware is not included in this repository; obtain
  it independently and only where its license permits.
- Obtain the target's **AUT XXUHHXJ1** Odin firmware: `G973FXXUHHXJ1` for S10
  or `G975FXXUHHXJ1` for S10+. Place its `AP`, `BL`, and `CSC_OXM` files in
  `out/odin/SM-G973F_AUT/` or `out/odin/SM-G975F_AUT/`, respectively.

### Clone and prepare firmware

```bash
git clone --branch seventeenqpr2 --recurse-submodules https://github.com/DaDevMikey/OneROM.git
cd OneROM
```

After placing the target Odin files in the appropriate directory, create the
matching marker so the extractor uses the local firmware:

```bash
# S10
printf '%s' 'G973FXXUHHXJ1/G973FOXMHHXJ1/G973FXXUHHXJ1/G973FXXUHHXJ1' > out/odin/SM-G973F_AUT/.downloaded
# S10+; use this instead when preparing beyond2lte
printf '%s' 'G975FXXUHHXJ1/G975FOXMHHXJ1/G975FXXUHHXJ1/G975FXXUHHXJ1' > out/odin/SM-G975F_AUT/.downloaded
```

Alternatively, the downloader can use a matching device identifier supplied
privately as `ONEROM_TARGET_ID`; do not commit it or share build logs containing
it. The downloader may fetch a different firmware revision, so the exact local
Odin files above are recommended for reproducing this build.

### Build commands

`seventeenqpr2` targets **One UI 9.5 (`s26u_95_native`)** exclusively. Set the
donor directory to your own path, then build each target separately:

```bash
export ONEUI95_DONOR_DIR="/absolute/path/to/S948BXXU7ZZLC"
./build.sh beyond1lte --release
./build.sh beyond2lte --release
```

An already extracted, matching donor in `out/fw/SM-S948B_OXM/` can be reused.
For manual use, set up the environment and call the build script:

```bash
source buildenv.sh beyond1lte
bash scripts/make_rom.sh --release
```

### Repository Layout (`seventeenqpr2`)
- `unica/configs/s26u_95_native.sh` & `unica/configs/version.sh`: The authoritative donor (`SM-S948BXXU7ZZLC`) and ROM-identity definitions.
- `unica/mods/`: System-wide One UI 9.5 mods (`settings`, `setupwizard`, `deknox`, `csc`, `bootanimation`, `bootsound`, `bootlogo`, `preload`, `tweaks`, etc.).
- `unica/patches/`: Framework/vendor-neutral One UI 9.5 patches (`product_feature` including `semwifi-service.jar` Hotspot fix, `fota`, `rro`, `signature`, `miscs`).
- `platform/exynos9820/patches/`: Exynos 9820 platform patches (`camera`, `face_unlock`, `appspoof`, `extradim`, `hrm`, `miscs` including SurfaceFlinger 60Hz lock and `patch_bluetooth_apex.py`, `stock_blobs`, `wallpaper_tilt`).
- `target/<device>/`: Device-specific configs, overlays, `kernel/` (`OneKERNEL+ 9.5`), and patches (`product_abilist`, `user_defaults`, `search_indexing`, `cutout`).

#### Build Flags
- `--debug` : Enables early ADB and USB debugging (`ro.debuggable=1`, `persist.sys.usb.config=mtp,adb`) before `sys.boot_completed` for rapid development and kernel bringup testing.
- `--release` : Production mode with USB debugging disabled (`ro.debuggable=0`, `persist.sys.usb.config=mtp`). This is the default.
- `--status <text>` : Sets the status displayed in Settings -> Software information. Defaults to `Public Beta`; for example, `--status "Release Candidate"`.
- `-f, --force` : Force complete re-execution and re-packaging of the ROM.
- `--no-rom-zip` : Extracts and patches partitions without assembling the flashable zip.

The signed ZIP is created in `out/` with the target codename in its name.
See [bugs.md](bugs.md) before testing. These steps do not build the kernel
from source; they package the boot images in `target/<device>/kernel/`.
The matching kernel source and its KernelSU submodule are in the linked
OneKernel branch. Proprietary firmware and prebuilt tools are separate inputs;
see the kernel README for details. Clones without the release signing key use
the public AOSP test key and will not produce byte-identical release ZIPs.

### Configuration ownership

Keep shared release metadata in `unica/configs/version.sh`, donor metadata in
`unica/configs/s26u_95_native.sh`, and device-specific values in
`target/<device>/config.sh`. `scripts/internal/gen_config_file.sh` reads those
files to create the build-local `out/config.sh`; do not edit that generated
file.

---

## Credits & Upstream Attribution

- **ExtremeROM / ExtremeXT**: For the foundation of the Samsung One UI porting toolkit.
- **UN1CA / Salvo Giangreco**: For the UN1CA modular ROM framework and build tools.
- **Creeeeger**: For the [Exynos 9820 Extreme Kernel](https://github.com/Creeeeger/9820_kernel) CPU/GPU overclock and kernel tree.
- **ArtisanROM**: For the Exynos 9820 kernel lineage and vendor bringup reference.
- **Rodrigo Brown / @rodrigonbrown-rgb**: For stellarRom, Galaxy S10+ (`beyond2lte`) bringup patches, dual front camera punch-hole assets, and Exynos 9820 platform optimizations.
- **KernelSU Next Team**: For modern root support on Android 17.
- **AaronB (`aaronthetechie1`)**: For the updated KernelSU integration,
  wallpaper tilt effect, and help with the face-unlock port.
- **Joshua Malava**: For the original Note10 One UI 9.5 app adapted for S10.
- **OneROM Contributors & @DaDevMikey**: For the OneROM port, patches, and native One UI 9 adaptation.

---

## Planned Features

- **Rear Heartbeat Sensor RGB LEDs & Disco Mode**: Kernel support for exposing the MAX86915 rear heartbeat sensor LEDs (Red, Green, Blue) alongside the rear flash/torch, with separate per-color toggles and a Disco mode inside a OneROM Settings popup (requires kernel driver support in `OneKernel-9820`; currently only the rear flash is supported).

---

## License

This project is licensed under [GNU General Public License v3.0](LICENSE). Upstream components, tools, and proprietary blobs retain their respective licenses and copyrights.
