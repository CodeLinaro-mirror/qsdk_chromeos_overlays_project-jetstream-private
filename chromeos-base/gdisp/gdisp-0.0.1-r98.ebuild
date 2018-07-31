# Copyright 2018 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("0f0f549725f616ee36fdf26101071697b3c65921" "5d97593474a68e8b496c2622a5e7e7037df68de5")
CROS_WORKON_TREE=("0e0d43bf4c3e9f19c97329658e0f34d019c68470" "b3d730b3364bfcf50359b5be65fa7b878298f5b4")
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
