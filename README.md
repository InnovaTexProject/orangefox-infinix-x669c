# OrangeFox R12.0 & TWRP 12.1 Unofficial — Infinix HOT 30i (`X669C`)

> [!WARNING]
> **DWYOR (Do With Your Own Risk)**
> Modifying partitions, unlocking bootloaders, or flashing unofficial custom recoveries carries inherent risk of bootloop or data loss. Always back up `boot_a`, `boot_b`, `vbmeta`, and `nvdata`/`nvram` (IMEI) first. You are solely responsible for any action taken on your device.

Automated GitHub Actions device tree and builder for **OrangeFox Recovery R12.0 (`fox_12.1`)** and **TWRP 12.1 Unofficial** targeting **Infinix HOT 30i (`X669C` / MediaTek Helio G37 `mt6765` / `CY-X669C-H6127`)**.

## Hardware & Build Architecture
- **Device & Model:** Infinix HOT 30i (`X669C` / `X669C-GL` / Board `CY-X669C-H6127`)
- **Tested Firmware:** `X669C-H6127AgAhAxAyBcBdBeBfBg-S-GL-250122V1402` (Global / Official Indonesia `ID` ROM — `XOS 12.0` / `xos12.0.0`, Android 12 `SP1A.210812.016`, Security Patch `2025-01`)
- **Compatibility Note:** Matches Infinix `X669C` (`MT6765` / `H6127` / Android 12 `BootHdr v2`) global/Indonesia builds with matching Trustonic TEE (`250121V700` keymaster TA). Always compare `ro.build.product` / `ro.board.platform` & back up stock `boot` first.
- **SoC & Arch:** MediaTek Helio G37 (`mt6765`), `arm64-v8a`
- **Boot Partition Layout:** `recovery-as-boot` (A/B slots, `32 MB` / `33,554,432` bytes hard limit)
- **Boot Image Format:** Android Boot Header v2, Page Size `2048`, `os_version=12.0.0`, `os_patch_level=2025-01`, Zopfli GZIP ramdisk (`CONFIG_RD_GZIP=y`)
- **Kernel & DTB:** Stock `4.19.191-00599-ga938e9a36bef-dirty` prebuilt kernel & DTB
- **TEE & Keymaster:** Stock `250121V700` Trustonic Keymaster TA (`0706000000000000000000000000004d.tlbin`) + `libMcClient.so` for working `/data` PIN/pattern decryption
- **Root Compatibility:** Uncompressed `system/bin/init` (compatible with Magisk / APatch / KernelPatch)

## Verified Test Status (Real Hardware `X669C`)
- Boot into recovery on both A/B slots (`fastboot boot` & slot-flashed recovery-as-boot)
- Display & touchscreen responsiveness
- FBE userdata decryption with device PIN
- MTP & ADB connectivity (`adb shell`)
- Full backup/restore test including critical partitions (`boot`, `nvram`, `nvdata`)

## Flashing Instructions
1. Download `OrangeFox-R12.0-Unofficial-X669C.img` (or `TWRP-12.1-Unofficial-X669C-boot.img`).
2. Reboot to bootloader (`adb reboot bootloader`).
3. Flash to your target slot or boot directly:
   ```sh
   fastboot flash boot OrangeFox-R12.0-Unofficial-X669C.img
   ```
   *(Or flash `OrangeFox-R12.0-Unofficial-X669C.zip` from an already-running custom recovery.)*
4. Always verify `SHA256SUMS.txt` before flashing.

## Credits
- **Maintainer:** Fariz (`@InnovaTex`)
- **Base Tree:** `sandrou555/Device_tree-X669C` (`Massatrio16`) & `SebaUbuntu/twrpdtgen`
