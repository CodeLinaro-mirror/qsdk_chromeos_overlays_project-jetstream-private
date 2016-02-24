# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("0bbe29484a631cc0ccd2060ecfb4fc5ebad21035" "e121e936106b08c00a10ec2040418f848079a58e")
CROS_WORKON_TREE=("c8497e0f1dfe19914a4bedc56f92c784ec24e8e3" "0dc8539338a7e97bc6f910450ee8c3c0781b0291")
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
