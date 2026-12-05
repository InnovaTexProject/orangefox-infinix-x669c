# OrangeFox R12.0 (fox_12.1) FULL-FEATURE build flags for Infinix HOT 30i (X669C / MT6765)
export FOX_AB_DEVICE=1
export OF_MAINTAINER="InnovaTex"
export FOX_TARGET_DEVICES="X669C,Infinix-X669C,tssi_64_infinix"
export FOX_LOCAL_CALLBACK_SCRIPT="device/infinix/X669C/fox_trim_callback.sh"
export OF_FLASHLIGHT_ENABLE=0
export OF_NO_ADDITIONAL_MIUI_PROPS_CHECK=1
export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
export OF_DONT_PATCH_ENCRYPTED_DEVICE=1
export OF_SKIP_MULTIUSER_FOLDERS_BACKUP=1
export OF_USE_MAGISKBOOT=1
export OF_USE_MAGISKBOOT_FOR_ALL_PATCHES=1
export OF_ALLOW_DISABLE_NAVBAR=0

# Display geometry (physical 720x1612 scaled 1.5x to OrangeFox 1080-wide canvas)
export OF_SCREEN_H=2418
export OF_STATUS_H=120
export OF_STATUS_INDENT_LEFT=72
export OF_STATUS_INDENT_RIGHT=72
export OF_CLOCK_POS=2
export OF_HIDE_NOTCH=0

# Full-Feature strategy for 32MB boot partition:
# 1. Offload extra CLI binaries (tar, sed, nano, xz, lz4, zstd, etc.) to /sdcard/Fox via installer zip
# 2. Keep UPX binary compression + trim only redundant decorative fonts (keep Roboto)
# 3. Kernel + ramdisk both Zopfli-compressed (pigz -11, 100% standard GZIP) in CI workflow
export FOX_CUSTOM_BINS_TO_SDCARD=1
export FOX_USE_TAR_BINARY=1
export FOX_USE_SED_BINARY=1
export FOX_USE_XZ_UTILS=1
export FOX_USE_LZ4_BINARY=1
export FOX_USE_ZSTD_BINARY=1
export FOX_USE_NANO_EDITOR=1
export FOX_COMPRESS_EXECUTABLES=1
export FOX_EXTREME_SIZE_REDUCTION=1
export FOX_VANILLA_BUILD=1
export FOX_DELETE_AROMAFM=1
export FOX_DELETE_MAGISK_ADDON=1
