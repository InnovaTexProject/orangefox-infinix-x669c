#!/bin/bash
# Called by OrangeFox_vendor.sh via FOX_LOCAL_CALLBACK_SCRIPT
# Arg1 = $FOX_RAMDISK, Arg2 = "--first-call" | "--last-call"
RAMDISK="$1"
STAGE="$2"

[ "$STAGE" != "--first-call" ] && exit 0
[ -d "$RAMDISK" ] || exit 0

echo "-- [InnovaTex] Pruning non-EN/ID languages, InterDisplay fonts, and extra compat matrices..."

# 1. Keep only English & Indonesian UI languages (~2.3MB raw saved)
if [ -d "$RAMDISK/twres/languages" ]; then
    find "$RAMDISK/twres/languages" -type f -name '*.xml' ! -name 'en.xml' ! -name 'id.xml' -delete
fi

# 2. Set default theme to Dark.xml (anti-glare) & swap 2026 InterDisplay fonts -> Roboto (~806KB raw saved)
TWRES="$RAMDISK/twres"
if [ -d "$TWRES" ]; then
    if [ -f "$TWRES/themes/styles/Dark.xml" ]; then
        cp -f "$TWRES/themes/styles/Dark.xml" "$TWRES/themes/style.xml"
        echo "-- [InnovaTex] Default UI theme set to Dark.xml"
    fi
    find "$TWRES" -type f -name '*.xml' -exec sed -i 's/InterDisplay/Roboto/g' {} +
    rm -f "$TWRES/fonts/InterDisplay-Medium.ttf" "$TWRES/fonts/InterDisplay-Regular.ttf"
    sed -i '/InterDisplay/d' "$TWRES/resources/images.xml" 2>/dev/null || true
fi

# 3. Drop legacy vintf compatibility_matrix 4/5/6 XMLs (~360KB raw saved)
rm -f \
    "$RAMDISK/system/etc/vintf/compatibility_matrix.4.xml" \
    "$RAMDISK/system/etc/vintf/compatibility_matrix.5.xml" \
    "$RAMDISK/system/etc/vintf/compatibility_matrix.6.xml"
