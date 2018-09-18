# Copyright 2018 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("c94fe6c53dd7ae7f0dc47695b8d3b13ce5c9f8a6" "a6bf8a4670ed2879e766b2bf4b1c1d86a1d0fcf7")
CROS_WORKON_TREE=("1b8da1eb6ca3aaf148bfa6039de0a5f4acb30ca2" "6b67362eaca8a76685514282c5ac326872441165")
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
	platform_test "run" "${OUT}/gdisp_remote_broker_manager_unittests"
}
