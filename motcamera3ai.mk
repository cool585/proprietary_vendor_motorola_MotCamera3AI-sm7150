#
# Copyright (C) 2008 - 2026 The Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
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
