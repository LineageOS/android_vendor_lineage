# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0

ifneq ($(LOCAL_MODULE_MAKEFILE),$(SOONG_ANDROID_MK))
$(call pretty-error,radio_file.mk may only be used from Soong)
endif

radio_file_installed := $(PRODUCT_OUT)/$(notdir $(LOCAL_SOONG_PREBUILT_IMAGE_SRC))

INSTALLED_RADIOIMAGE_TARGET += $(radio_file_installed)

$(radio_file_installed): $(LOCAL_SOONG_PREBUILT_IMAGE_SRC) $(LOCAL_PREBUILT_MODULE_FILE)
	$(copy-file-to-target)

radio_file_installed :=
