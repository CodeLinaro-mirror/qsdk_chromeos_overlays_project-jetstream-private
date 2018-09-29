# Copyright 2018 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("c0c55b2d4c47ad704ffda213a8634cfad76b6bca" "f407bf852576c4c7d673a2e2b5a5f4b41bba97d3")
CROS_WORKON_TREE=("57309fe8b1afc5205a9823b651971156ba5284ab" "718281075c91436b96ea5d87188288c492e60e80")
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
