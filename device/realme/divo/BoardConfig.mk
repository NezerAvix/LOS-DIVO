#
# Copyright (C) 2021-2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Partitions
# Stock RMX3800 super is 15569256448. 16 GiB does not fit this device.
BOARD_SUPER_PARTITION_SIZE := 15569256448

# Include the common OEM chipset BoardConfig.
include device/oneplus/sm8650-common/BoardConfigCommon.mk

DEVICE_PATH := device/realme/divo

# Assert
TARGET_OTA_ASSERT_DEVICE := RE5C4FL1

# Display
TARGET_SCREEN_DENSITY := 560

# Stock composer is an Oplus binary. Build the QTI one from
# hardware/qcom-caf/sm8650/display instead. The optical fingerprint mask
# lives behind this flag in that composer.
$(call soong_config_set_bool,qtidisplay,oplus_udfps,true)

# Kernel: stock RMX3800 dtbo/dtb. Do not point BOARD_PREBUILT_DTBOIMAGE at
# the source tree — Lineage kernel.mk treats that as a $OUT build output.
# There is no CONFIG_DIVO_DTB in sm8650-devicetrees yet.
# Keep ccache out of kernel kconfig, which rejects CC="ccache clang".
KERNEL_CC := CC=clang LD=ld.lld
BOARD_CUSTOM_DTBOIMG_MK := $(DEVICE_PATH)/dtbo.mk
BOARD_CUSTOM_DTBIMG_MK := $(DEVICE_PATH)/dtb.mk

# Properties
TARGET_ODM_PROP += $(DEVICE_PATH)/odm.prop
TARGET_SYSTEM_EXT_PROP += $(DEVICE_PATH)/system_ext.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Market name must be readable by apps. The generic vendor prop type hides it.
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Recovery
TARGET_RECOVERY_UI_MARGIN_HEIGHT := 103
# 560 dpi selects xxxhdpi. That logo is 1024 px wide on a 1264 px panel, so the
# back icon is placed at a negative x and gr_blit drops it.
TARGET_RECOVERY_DENSITY := xxhdpi

# Include the proprietary files BoardConfig.
include vendor/realme/divo/BoardConfigVendor.mk
