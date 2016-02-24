# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("0bbe29484a631cc0ccd2060ecfb4fc5ebad21035" "24538b151e3883ad8ee3c478824e064c4971cd5e")
CROS_WORKON_TREE=("c8497e0f1dfe19914a4bedc56f92c784ec24e8e3" "e2ae9cb0b153f69fb0b9e929a0a9b834e659bc01")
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
