# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("b629aee2f0ff2373a85ddaedc755eba07f925998" "3ae13d0b674d787837edf728381c9d26affa13ad")
CROS_WORKON_TREE=("2b922c74846b249e6a7d1d00698797cc19fd94f6" "4baa07564d5cd34d102956032341f12c7b7f20b4")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/vox"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/platform/vox"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/vox"
)

PLATFORM_SUBDIR="vox"
DESCRIPTION="Jetstream Voice Daemons"

inherit cros-workon platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"

RDEPEND="
	chromeos-base/libchrome
	chromeos-base/speech-micro
	dev-libs/protobuf
	media-libs/flac
	"

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/vox"
}
