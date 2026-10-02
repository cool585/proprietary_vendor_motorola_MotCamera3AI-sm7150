#
# SPDX-FileCopyrightText: The Android Open Source Project
# SPDX-License-Identifier: Apache-2.0
#

# SOONG NAMESPACES
PRODUCT_SOONG_NAMESPACES += \
    vendor/motorola/MotCameraAI/MotCamera3AI-sm7150

# Moto Camera AI Common
$(call inherit-product, vendor/motorola/MotCameraAI-common/common.mk)

# Moto Camera 3 AI for sm7150
# Devices: hanoi, hanoip.

# Version: 2.0.36
ifneq (,$(filter %hanoi %hanoip, $(TARGET_MOTCAMERA4)))
$(call inherit-product, vendor/motorola/MotCamera3AI-sm7150/hanoip/hanoip.mk)
endif
