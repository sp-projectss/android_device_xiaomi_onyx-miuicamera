#
# Copyright (C) 2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from the proprietary version
$(call inherit-product, vendor/xiaomi/onyx-miuicamera/onyx-miuicamera-vendor.mk)

# Camera
$(call soong_config_set_bool,camera,override_format_from_reserved,true)

# Hypsys_system
PRODUCT_PACKAGES += \
    vendor.xiaomi.hardware.misys-service

# Public libraries
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/public.libraries-xiaomi.txt:$(TARGET_COPY_OUT_SYSTEM)/etc/public.libraries-xiaomi.txt

# Priv-app permission
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/privapp-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-miuicamera.xml

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Sysconfig
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/miuicamera-hiddenapi-package-allowlist.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/sysconfig/miuicamera-hiddenapi-package-allowlist.xml

# 9 camera assets absent from the onyx stock dump (taken from klee stock)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/odm/etc/camera/videofilter/169_LeicaChrome.png:$(TARGET_COPY_OUT_ODM)/etc/camera/videofilter/169_LeicaChrome.png \
    $(LOCAL_PATH)/prebuilts/odm/etc/camera/videofilter/170_LeicaClassic.png:$(TARGET_COPY_OUT_ODM)/etc/camera/videofilter/170_LeicaClassic.png \
    $(LOCAL_PATH)/prebuilts/odm/etc/camera/videofilter/171_LeicaContemporary.png:$(TARGET_COPY_OUT_ODM)/etc/camera/videofilter/171_LeicaContemporary.png \
    $(LOCAL_PATH)/prebuilts/odm/etc/camera/videofilter/172_LeicaEternal.png:$(TARGET_COPY_OUT_ODM)/etc/camera/videofilter/172_LeicaEternal.png \
    $(LOCAL_PATH)/prebuilts/odm/etc/camera/videofilter/173_LeicaBrass.png:$(TARGET_COPY_OUT_ODM)/etc/camera/videofilter/173_LeicaBrass.png \
    $(LOCAL_PATH)/prebuilts/odm/etc/camera/videofilter/174_LeicaTeal.png:$(TARGET_COPY_OUT_ODM)/etc/camera/videofilter/174_LeicaTeal.png \
    $(LOCAL_PATH)/prebuilts/odm/etc/camera/videofilter/175_LeicaIModelA.png:$(TARGET_COPY_OUT_ODM)/etc/camera/videofilter/175_LeicaIModelA.png \
    $(LOCAL_PATH)/prebuilts/odm/etc/camera/72.png:$(TARGET_COPY_OUT_ODM)/etc/camera/72.png \
    $(LOCAL_PATH)/prebuilts/odm/etc/camera/73.png:$(TARGET_COPY_OUT_ODM)/etc/camera/73.png
# Default permissions
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/miuicamera-permissions.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/default-permissions/miuicamera-permissions.xml

# Init scripts
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/init/init.miuicamera.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.miuicamera.rc

# Watermark font daemon
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/bin/wmfontd.sh:$(TARGET_COPY_OUT_VENDOR)/bin/miuicamera_wmfontd.sh
