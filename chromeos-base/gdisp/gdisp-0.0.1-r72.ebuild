# Copyright 2018 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("db461a5e29b3532bb93fb80e0ec8a3e55df12ad0" "6f479f045ffe51b8576a01c74417fefb83c5b401")
CROS_WORKON_TREE=("565f01fc0bc62526e404666b0ac2e9378b301a86" "ffaea3b2b260a1e91bb5fb69a288b3daf6d300a8")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/gdisp"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/platform/gdisp"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/gdisp"
)

PLATFORM_SUBDIR="gdisp"

DESCRIPTION="gDisp Generic Data Dispatching Framework"

inherit cros-workon platform

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"

IUSE="test"

RDEPEND="
	chromeos-base/libchrome
	dev-libs/grpc
	"

DEPEND="
	${RDEPEND}
	dev-cpp/gtest
	"

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/gdisp"
}

src_install() {
	dosbin "${OUT}/gdisp-broker"
}
