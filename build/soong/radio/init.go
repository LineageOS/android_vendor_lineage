// SPDX-FileCopyrightText: The LineageOS Project
// SPDX-License-Identifier: Apache-2.0

package radio

import (
	"android/soong/android"
)

var pctx = android.NewPackageContext("lineage/soong/radio")

func init() {
	RegisterBuildComponents(android.InitRegistrationContext)
}

func RegisterBuildComponents(ctx android.RegistrationContext) {
	ctx.RegisterModuleType("lineage_custom_image", CustomImageFactory)
	ctx.RegisterModuleType("lineage_radio_file", RadioFileFactory)
}
