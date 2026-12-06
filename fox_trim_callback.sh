#!/bin/bash
# Called by OrangeFox_A12.sh via FOX_LOCAL_CALLBACK_SCRIPT
# Note: --first-call runs right before UPX compression and mkbootfs (affects boot.img!)
#       --last-call runs only right before packing the installer zip.
set -e
RAMDISK="$1"
STAGE="$2"
[ -d "$RAMDISK" ] || exit 0
TWRES="$RAMDISK/twres"

if [ "$STAGE" = "--first-call" ]; then
    echo "-- [InnovaTex --first-call] Pruning extra languages, fonts, terminfo, compat matrices + setting Dark & WIB..."

    # 1. Keep only English & Indonesian UI languages
    if [ -d "$RAMDISK/twres/languages" ]; then
        find "$RAMDISK/twres/languages" -type f -name '*.xml' ! -name 'en.xml' ! -name 'id.xml' -delete
    fi

    # 2. Default theme = Dark.xml, swap InterDisplay -> Roboto, pre-seed Asia/Jakarta WIB (UTC+7)
    if [ -d "$TWRES" ]; then
        if [ -f "$TWRES/themes/styles/Dark.xml" ]; then
            cp -f "$TWRES/themes/styles/Dark.xml" "$TWRES/themes/style.xml"
            echo "-- [InnovaTex] Default UI theme set to Dark.xml"
        fi
        find "$TWRES" -type f -name '*.xml' -exec sed -i 's/InterDisplay/Roboto/g' {} +
        rm -f "$TWRES/fonts/InterDisplay-Medium.ttf" "$TWRES/fonts/InterDisplay-Regular.ttf"
        sed -i '/InterDisplay/d' "$TWRES/resources/images.xml" 2>/dev/null || true

        if [ -f "$TWRES/resources/vars.xml" ] && ! grep -q 'tw_time_zone_guisel' "$TWRES/resources/vars.xml"; then
            sed -i 's|</variables>|        <variable name="tw_time_zone_guisel" value="THAIST-7;THAIDT" persist="1"/>\n        <variable name="tw_time_zone" value="THAIST-7" persist="1"/>\n        <variable name="tw_time_zone_guidst" value="0" persist="1"/>\n        <variable name="tw_time_zone_guioffset" value="0" persist="1"/>\n</variables>|' "$TWRES/resources/vars.xml"
            echo "-- [InnovaTex] Pre-seeded WIB (UTC+7 Jakarta) timezone defaults in vars.xml"
        fi
    fi

    # 3. Trim ~2,775 vintage terminfo entries (~3.1MB raw) to keep room for raw init + tzdata + Magisk
    if [ -d "$RAMDISK/system/etc/terminfo" ]; then
        find "$RAMDISK/system/etc/terminfo" -type f \
            ! -name 'linux' ! -name 'xterm' ! -name 'xterm-256color' ! -name 'screen' ! -name 'vt100' \
            -delete
        find "$RAMDISK/system/etc/terminfo" -type d -empty -delete 2>/dev/null || true
        echo "-- [InnovaTex] Trimmed terminfo to core terminals"
    fi

    # 4. Drop legacy vintf compatibility_matrix 3/4/6 XMLs (X669C uses target-level 5)
    rm -f \
        "$RAMDISK/system/etc/vintf/compatibility_matrix.3.xml" \
        "$RAMDISK/system/etc/vintf/compatibility_matrix.4.xml" \
        "$RAMDISK/system/etc/vintf/compatibility_matrix.6.xml"

    # 5. For standalone TWRP builds: UPX-pack heavy non-init ELF tools via absolute /usr/bin/upx (bypass Soong PATH_Tools)
    UPX_BIN="/usr/bin/upx"
    [ -x "$UPX_BIN" ] || UPX_BIN="$(command -v upx 2>/dev/null || true)"
    if [ "${TWRP_TRIM_UPX:-0}" = "1" ] && [ -n "$UPX_BIN" ]; then
        echo "-- [InnovaTex] UPX-packing heavy non-init TWRP binaries using $UPX_BIN..."
        for bin in \
            recovery update_engine_sideload adbd keystore2 fastbootd minadbd \
            fsck.f2fs sload_f2fs e2fsck make_f2fs sgdisk toybox sh \
            avbctl hwservicemanager keystore_cli_v2 exfat-fuse toolbox; do
            f="$RAMDISK/system/bin/$bin"
            if [ -f "$f" ] && [ ! -L "$f" ]; then
                "$UPX_BIN" --lzma "$f" >/dev/null 2>&1 || true
            fi
        done
    fi

    exit 0
fi

# --last-call runs before zip creation ($1 = temp zip dir)
if [ "$STAGE" = "--last-call" ] && [ -f "$RAMDISK/system/bin/init" ]; then
    if grep -qa "UPX!" "$RAMDISK/system/bin/init" 2>/dev/null; then
        upx -d "$RAMDISK/system/bin/init" || true
    fi
fi
