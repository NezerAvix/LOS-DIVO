#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Concatenated DTB from stock RMX3800 vendor_boot.img. In-tree merge_dtbs
# needs CONFIG_DIVO_DTB overlays that are not in sm8650-devicetrees yet.
$(INSTALLED_DTBIMAGE_TARGET): device/realme/divo/prebuilt/dtb.img
	$(hide) mkdir -p $(dir $@)
	$(hide) cp -f $< $@
