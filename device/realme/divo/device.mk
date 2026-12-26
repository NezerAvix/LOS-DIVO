#
# Copyright (C) 2021-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# AAPT
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxxhdpi

# Audio
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/audio_policy_volumes.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_volumes.xml \
    $(LOCAL_PATH)/configs/audio/default_volume_tables.xml:$(TARGET_COPY_OUT_VENDOR)/etc/default_volume_tables.xml

# Boot animation
TARGET_SCREEN_HEIGHT := 2780
TARGET_SCREEN_WIDTH := 1264

# Display
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/display/displayconfig.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630946767305636995.xml

# Keymint
PRODUCT_PACKAGES += \
    android.hardware.security.keymint3-service.strongbox.nxp \
    android.hardware.weaver-service.nxp

# LiveDisplay
$(call soong_config_set_bool,OPLUS_LINEAGE_LIVEDISPLAY_HAL,ENABLE_SE,false)

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay-lineage

PRODUCT_PACKAGES += \
    OPlusFrameworksResTarget \
    OPlusSettingsProviderResTarget \
    OPlusSettingsResTarget \
    OPlusSystemUIResTarget \
    OPlusWifiResTarget \
    OplusDozeResTarget

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Touch features
$(call soong_config_set_bool,OPLUS_LINEAGE_TOUCH_HAL,ENABLE_GM,true)

# Vibrator
# ColorOS plays qcom-hv-haptics FIFO waveforms from odm/etc/vibrator.
# RichTap on /dev/awinic_haptic is a flatter click.
$(call soong_config_set_bool,OPLUS_LINEAGE_VIBRATOR_HAL,USE_EFFECT_STREAM,true)
PRODUCT_PACKAGES += \
    vendor.qti.hardware.vibrator.service.oplus
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,vendor/realme/divo/proprietary/odm/etc/vibrator,$(TARGET_COPY_OUT_ODM)/etc/vibrator)

# WiFi
# Modem regdb does not set the ODM NO11AX flag for RU.
# Override WCNSS_qcom_cfg.ini to filter multicast/broadcast packets during suspend.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/wifi/regdb.bin:$(TARGET_COPY_OUT_ODM)/etc/wifi/kiwi/regdb.bin \
    $(LOCAL_PATH)/configs/wifi/WCNSS_qcom_cfg.ini:$(TARGET_COPY_OUT_VENDOR)/firmware/wlan/qca_cld/kiwi_v2/WCNSS_qcom_cfg.ini

# WiFi firmware symlinks
PRODUCT_PACKAGES += \
    firmware_wlan_mac.bin_symlink

# Face unlock proc nodes. The service rc lives in odm/etc/init.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/init/init.divo.display.rc:$(TARGET_COPY_OUT_ODM)/etc/init/init.divo.display.rc \
    $(LOCAL_PATH)/init/init.divo.face.rc:$(TARGET_COPY_OUT_ODM)/etc/init/init.divo.face.rc

# Sensors
# RMX3800 does not ship barometer, ambient temperature, or relative humidity hardware.
TARGET_EXCLUDE_ENV_SENSORS := true

# Inherit from the common OEM chipset makefile.
$(call inherit-product, device/oneplus/sm8650-common/common.mk)

# Inherit from the proprietary files makefile.
$(call inherit-product, vendor/realme/divo/divo-vendor.mk)
