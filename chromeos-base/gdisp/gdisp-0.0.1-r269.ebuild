# Copyright 2018 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("d5df3797223b2e4c82e1e4c7bfe8864c8c91b60c" "618d54dd5dab4f25b42a3c7842a465dd54d3949a")
CROS_WORKON_TREE=("845663a0be19f4eaa5a0f6c9fdeb69275dac8079" "b8852c8c00ffd32cd21267084eec1e957e468294")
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
	platform_test "run" "${OUT}/gdisp-client_unittests"
}
