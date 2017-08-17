# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("15f8d636eada3869f897f8df9f15fc3a76d30b63" "f6ae4aae5bd03a893756b7cf0e9097f1e3dd2c59" "73a810e3807efdc362562e8f1bfbee5cca100864" "0ff097a95030cfad5302275f6f86db13592532dc")
CROS_WORKON_TREE=("291b4a2c375ccbe71c363a03c66ac5487fce0034" "dde42992544f454c551fc9ec3d009b9449ffff37" "5a2c22a874f893389cadb6cf15512a637d98f5d8" "74da16a3451eeb3eec91d70d4f80e683a5e34edf")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap"
	"platform/ap/wireless"
	"platform/ap-daemons"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap"
	"chromeos/ap/wireless"
	"chromeos/ap-daemons"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap"
	"${S}/platform/ap/wireless"
	"${S}/platform/ap-daemons"
)

PLATFORM_SUBDIR="ap-infra"
DESCRIPTION="Jetstream infrastructure daemons and libs shared across products"

inherit cros-workon platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/buffet
	chromeos-base/libbrillo
	chromeos-base/metrics
	chromeos-base/shill
	dev-cpp/gflags
	dev-libs/protobuf
	"

DEPEND="
	${RDEPEND}
	dev-cpp/gtest
	"

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/ap"
}

src_install() {
	dosbin "${OUT}"/ap-api-server
	dosbin "${OUT}"/ap-attestation-client
	dosbin "${OUT}"/ap-diagnostics
}

src_test() {
	platform_test "run" "${OUT}/ap-infra_unittests"
}

pkg_preinst() {
	enewuser ap-api-server
	enewuser ap-diagnostics
	enewgroup ap-api-server
	enewgroup ap-diagnostics
}
