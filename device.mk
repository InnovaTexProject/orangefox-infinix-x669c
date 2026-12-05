#
# Copyright (C) 2024 The Android Open Source Project
# Copyright (C) 2024 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/infinix/X669C

# A/B
AB_OTA_PARTITIONS += \
    boot \
    dtbo \
    lk \
    preloader \
    product \
    system \
    system_ext \
    vbmeta \
    vbmeta_system \
    vbmeta_vendor \
    vendor \
    vendor_boot

# Dynamic Partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# VNDK
PRODUCT_TARGET_VNDK_VERSION := 30

# API
PRODUCT_SHIPPING_API_LEVEL := 31

# Trustonic TEE, FBE crypto & Asia/Jakarta (WIB) properties
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware.kmsetkey=trustonic \
    ro.hardware.gatekeeper=trustonic \
    ro.hardware.paytrigger=trustonic \
    ro.mtk_trustonic_tee_support=1 \
    ro.vendor.mtk_trustonic_tee_support=1 \
    ro.hardware=mt6765 \
    ro.mediatek.platform=MT6765 \
    ro.crypto.support_metadata_encrypt=true \
    ro.crypto.volume.filenames_mode=aes-256-cts \
    ro.virtual_ab.enabled=true \
    persist.sys.timezone=Asia/Jakarta

# Health HAL
PRODUCT_PACKAGES += \
    android.hardware.health@2.1-impl \
    android.hardware.health@2.1-service \
    libhealthd.$(PRODUCT_PLATFORM)

# Boot control HAL
PRODUCT_PACKAGES += \
    android.hardware.boot@1.2-impl.recovery \
    android.hardware.boot@1.2-impl

PRODUCT_PACKAGES_DEBUG += \
    bootctrl.mt6765

# Fastbootd
PRODUCT_PACKAGES += \
    android.hardware.fastboot@1.0-impl-mock \
    fastbootd

PRODUCT_EXTRA_RECOVERY_KEYS += \
    $(LOCAL_PATH)/security/releasekey
