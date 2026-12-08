#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Configure Virtual A/B
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota.mk)

# Inherit some common twrp stuff.
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from haydn device
$(call inherit-product, device/xiaomi/haydn/device.mk)

PRODUCT_DEVICE := haydn
PRODUCT_NAME := twrp_haydn
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := Redmi K40 Pro
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="haydn-user 13 RKQ1.211001.001 V816.0.15.0.UKKCNXM release-keys"

BUILD_FINGERPRINT := Xiaomi/haydn/haydn:13/RKQ1.211001.001/V816.0.15.0.UKKCNXM:user/release-keys

# Assert
TARGET_OTA_ASSERT_DEVICE := haydn,haydnpro,haydn_in,haydnin

# Theme
TW_STATUS_ICONS_ALIGN := center
TW_Y_OFFSET := 88
TW_H_OFFSET := -88