// Copyright 2026 The LineageOS Project.
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

package radio

import (
	"encoding/hex"

	"github.com/google/blueprint"
	"github.com/google/blueprint/proptools"

	"android/soong/android"
)

var checkSha1Rule = pctx.AndroidStaticRule("checkSha1",
	blueprint.RuleParams{
		Command2: blueprint.NewCommand(
			android.Echo, ` "$sha1  $in" | `,
			android.Sha1sum, ` -cs - && `,
			android.Touch, ` $out`,
		),
		Description: "check SHA1 of $in",
	},
	"sha1")

type PrebuiltImageProperties struct {
	Src  *string `android:"path"`
	Sha1 *string
}

type PrebuiltImage struct {
	android.ModuleBase

	properties PrebuiltImageProperties
	makefile   string

	src   android.Path
	stamp android.WritablePath
}

func newPrebuiltImage(makefile string) android.Module {
	module := &PrebuiltImage{makefile: makefile}
	module.AddProperties(&module.properties)
	android.InitAndroidArchModule(module, android.DeviceSupported, android.MultilibCommon)
	return module
}

func RadioFileFactory() android.Module {
	return newPrebuiltImage("vendor/lineage/build/core/radio_file.mk")
}

func CustomImageFactory() android.Module {
	return newPrebuiltImage("vendor/lineage/build/core/custom_image.mk")
}

func (this *PrebuiltImage) GenerateAndroidBuildActions(ctx android.ModuleContext) {
	if this.properties.Src == nil {
		ctx.PropertyErrorf("src", "Source cannot be empty")
		return
	}

	sha1 := proptools.String(this.properties.Sha1)
	if digest, err := hex.DecodeString(sha1); err != nil || len(digest) != 20 {
		ctx.PropertyErrorf("sha1", "Should be a SHA1 hex digest")
		return
	}

	this.src = android.PathForModuleSrc(ctx, *this.properties.Src)
	this.stamp = android.PathForModuleOut(ctx, this.src.Base()+".sha1")

	ctx.Build(pctx, android.BuildParams{
		Rule:   checkSha1Rule,
		Input:  this.src,
		Output: this.stamp,
		Args: map[string]string{
			"sha1": sha1,
		},
	})

	ctx.SetOutputFiles(android.Paths{this.stamp}, "")
}

func (this *PrebuiltImage) AndroidMkEntries() []android.AndroidMkEntries {
	return []android.AndroidMkEntries{{
		Class:      "FAKE",
		OutputFile: android.OptionalPathForPath(this.stamp),
		Include:    this.makefile,
		ExtraEntries: []android.AndroidMkExtraEntriesFunc{
			func(ctx android.AndroidMkExtraEntriesContext, entries *android.AndroidMkEntries) {
				entries.SetPath("LOCAL_SOONG_PREBUILT_IMAGE_SRC", this.src)
			},
		},
	}}
}
