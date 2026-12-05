#!/bin/bash
# Called by OrangeFox_vendor.sh via FOX_LOCAL_CALLBACK_SCRIPT
# Arg1 = $FOX_RAMDISK, Arg2 = "--first-call" | "--last-call"
set -e
RAMDISK="$1"
STAGE="$2"
[ -d "$RAMDISK" ] || exit 0
TWRES="$RAMDISK/twres"

if [ "$STAGE" = "--first-call" ]; then
    echo "-- [InnovaTex --first-call] Pruning extra languages, InterDisplay fonts, setting Dark theme & Jakarta WIB..."

    # 1. Keep only English & Indonesian UI languages
    if [ -d "$RAMDISK/twres/languages" ]; then
        find "$RAMDISK/twres/languages" -type f -name '*.xml' ! -name 'en.xml' ! -name 'id.xml' -delete
    fi

    # 2. Default theme = Dark.xml & swap InterDisplay fonts -> Roboto
    if [ -d "$TWRES" ]; then
        if [ -f "$TWRES/themes/styles/Dark.xml" ]; then
            cp -f "$TWRES/themes/styles/Dark.xml" "$TWRES/themes/style.xml"
            echo "-- [InnovaTex] Default UI theme set to Dark.xml"
        fi
        find "$TWRES" -type f -name '*.xml' -exec sed -i 's/InterDisplay/Roboto/g' {} +
        rm -f "$TWRES/fonts/InterDisplay-Medium.ttf" "$TWRES/fonts/InterDisplay-Regular.ttf"
        sed -i '/InterDisplay/d' "$TWRES/resources/images.xml" 2>/dev/null || true

        # 3. Pre-seed Asia/Jakarta (UTC+7 / WIB) default timezone variables
        if [ -f "$TWRES/resources/vars.xml" ] && ! grep -q 'tw_time_zone_guisel' "$TWRES/resources/vars.xml"; then
            sed -i 's|</variables>|        <variable name="tw_time_zone_guisel" value="THAIST-7;THAIDT" persist="1"/>\n        <variable name="tw_time_zone" value="THAIST-7" persist="1"/>\n        <variable name="tw_time_zone_guidst" value="0" persist="1"/>\n        <variable name="tw_time_zone_guioffset" value="0" persist="1"/>\n</variables>|' "$TWRES/resources/vars.xml"
            echo "-- [InnovaTex] Pre-seeded WIB (UTC+7 Jakarta) timezone defaults in vars.xml"
        fi
    fi
    exit 0
fi

if [ "$STAGE" = "--last-call" ]; then
    echo "-- [InnovaTex --last-call] Unpacking init for Magisk + trimming terminfo & extra compat matrices..."

    # 1. CRITICAL: Magisk magiskinit must binary-patch '/system/bin/init' -> '/data/magiskinit'
    #    If FOX_COMPRESS_EXECUTABLES=1 UPX-packed system/bin/init, decompress ONLY init!
    INIT_BIN="$RAMDISK/system/bin/init"
    if [ -f "$INIT_BIN" ]; then
        if grep -qa "UPX!" "$INIT_BIN" 2>/dev/null; then
            echo "-- [InnovaTex] Decompressing UPX from system/bin/init for Magisk compatibility..."
            upx -d "$INIT_BIN"
        fi
        if ! grep -qa "/system/bin/init" "$INIT_BIN"; then
            echo "ERROR: system/bin/init missing '/system/bin/init' string!" >&2
            exit 1
        fi
        echo "-- [InnovaTex] system/bin/init verified raw ($(stat -c%s "$INIT_BIN") bytes)"
    fi

    # 2. Remove ~2,775 vintage terminfo entries (~3.1MB raw) while keeping modern terminals
    if [ -d "$RAMDISK/system/etc/terminfo" ]; then
        find "$RAMDISK/system/etc/terminfo" -type f \
            ! -name 'linux' ! -name 'xterm' ! -name 'xterm-256color' ! -name 'screen' ! -name 'vt100' \
            -delete
        find "$RAMDISK/system/etc/terminfo" -type d -empty -delete 2>/dev/null || true
        echo "-- [InnovaTex] Trimmed terminfo to core terminals"
    fi

    # 3. Drop legacy vintf compatibility_matrix 3/4/6 XMLs (X669C uses target-level 5)
    rm -f \
        "$RAMDISK/system/etc/vintf/compatibility_matrix.3.xml" \
        "$RAMDISK/system/etc/vintf/compatibility_matrix.4.xml" \
        "$RAMDISK/system/etc/vintf/compatibility_matrix.6.xml"

    # 4. Ensure Dark theme stays active after any late OrangeFox resource copies
    if [ -f "$TWRES/themes/styles/Dark.xml" ]; then
        cp -f "$TWRES/themes/styles/Dark.xml" "$TWRES/themes/style.xml"
    fi
fi
