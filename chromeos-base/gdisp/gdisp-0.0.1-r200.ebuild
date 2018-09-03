# Copyright 2018 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("a504beb965b11ae4849d2c063cd9cc225dbce5bb" "80cbff2a869b30d9bb32faa0ec8a187002ae04a5")
CROS_WORKON_TREE=("a1e8cb6a3cd3bd3ef554a8c4289306f3fcafbbbd" "d3177f6057aa57de54a72b83c89ee979ca3e8ebb")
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
	chromeos-base/libbrillo
	chromeos-base/libchrome
	dev-cpp/gflags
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

src_test() {
	platform_test "run" "${OUT}/gdisp_broker_internal_unittests"
	platform_test "run" "${OUT}/gdisp_common_unittests"
	platform_test "run" "${OUT}/gdisp_grpc_unittests"
}
