# Copyright 2018 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("df756b2ca89469cebcc34506225e0b068c5fb846" "55ce16daa1720d98e4879e418b3b8be8001ca383")
CROS_WORKON_TREE=("610eb071b41e6629ace88d78fcd35a0476391625" "0da403f53abbbce0bad49acaf41e030abbccbc8e")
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
