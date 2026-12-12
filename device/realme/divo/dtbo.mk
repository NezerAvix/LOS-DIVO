#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Stock RMX3800 dtbo.img — kernel/oneplus/sm8650-devicetrees has no
# CONFIG_DIVO_DTB pineapple overlays yet.
$(BOARD_PREBUILT_DTBOIMAGE): device/realme/divo/prebuilt/dtbo.img
	$(hide) mkdir -p $(dir $@)
	$(hide) cp -f $< $@
