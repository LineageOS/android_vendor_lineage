# Copyright (C) 2026 The LineageOS Project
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

ifneq ($(LOCAL_MODULE_MAKEFILE),$(SOONG_ANDROID_MK))
$(call pretty-error,custom_image.mk may only be used from Soong)
endif

custom_image_installed := $(PRODUCT_OUT)/$(notdir $(LOCAL_SOONG_PREBUILT_IMAGE_SRC))

INSTALLED_RADIOIMAGE_TARGET += $(custom_image_installed)

$(custom_image_installed): $(LOCAL_PREBUILT_MODULE_FILE)

custom_image_installed :=
