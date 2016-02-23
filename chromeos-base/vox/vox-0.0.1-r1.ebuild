# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("7fa4e76be54aa32802c4c42b99e51be8cb7c5cdd" "3ae13d0b674d787837edf728381c9d26affa13ad")
CROS_WORKON_TREE=("a458a7d0916155563faf6c9befd27490cd3ad326" "4baa07564d5cd34d102956032341f12c7b7f20b4")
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
