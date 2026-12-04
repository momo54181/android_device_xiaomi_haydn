#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Omni stuff.
$(call inherit-product, vendor/omni/config/common.mk)

# Inherit from haydn device
$(call inherit-product, device/xiaomi/haydn/device.mk)

PRODUCT_DEVICE := haydn
PRODUCT_NAME := omni_haydn
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := M2012K11C
PRODUCT_MANUFACTURER := xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="haydn-user 13 RKQ1.211001.001 V816.0.15.0.UKKCNXM release-keys"

BUILD_FINGERPRINT := Xiaomi/haydn/haydn:13/RKQ1.211001.001/V816.0.15.0.UKKCNXM:user/release-keys
