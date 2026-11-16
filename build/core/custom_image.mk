# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0

ifneq ($(LOCAL_MODULE_MAKEFILE),$(SOONG_ANDROID_MK))
$(call pretty-error,custom_image.mk may only be used from Soong)
endif

custom_image_installed := $(PRODUCT_OUT)/$(notdir $(LOCAL_SOONG_PREBUILT_IMAGE_SRC))

INSTALLED_RADIOIMAGE_TARGET += $(custom_image_installed)

$(custom_image_installed): $(LOCAL_PREBUILT_MODULE_FILE)

custom_image_installed :=
