#
# Copyright (C) 2023 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/ayn/odin2thor

# Inherit from device.mk configuration
$(call inherit-product, $(DEVICE_PATH)/device.mk)

# Release name
PRODUCT_RELEASE_NAME := odin2thor

## Device identifier
PRODUCT_DEVICE := odin2thor
PRODUCT_NAME := twrp_odin2thor
PRODUCT_BRAND := AYN
PRODUCT_MODEL := AYN Thor
PRODUCT_MANUFACTURER := AYN

# Assert
TARGET_OTA_ASSERT_DEVICE := odin2thor

# Theme
TW_STATUS_ICONS_ALIGN := center
