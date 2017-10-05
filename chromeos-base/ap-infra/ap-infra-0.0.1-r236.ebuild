# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("3c540369674391796e3a0acd64dd44a3800b74e9" "529638e2914efadd5fa56647bb76a0def2438fbe" "71cde4b0d27ad076aee9e237f969de072dc05c2f" "0960de45042cf3f3e18b88f69bcbb61bf16b13b3")
CROS_WORKON_TREE=("b2b346744708ffb97aef598eb68172b12958e3ff" "a4009314595326b0ef5a8286536b3dbb411db747" "e5dcb0625986ae411ab5d8cc40b9c87e9b2ffdb9" "9f4c734704c7ffece191b6b635b4f40f484e3817")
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

inherit cros-workon platform user generate-upstart-conditions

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
	!chromeos-base/ap-monlog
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
	dosbin "${OUT}"/ap-monlog
	dosbin "${OUT}"/ap-pipe-reader

	insinto /etc/
	doins -r "${S}"/etc/*

	insinto /etc/ap/
	doins -r "${OUT}"/job_triggers

	generate_upstart_conditions "${D}/etc/init/"*
}

src_test() {
	platform_test "run" "${OUT}/ap-infra_unittests"
}

pkg_preinst() {
	enewuser ap-api-server
	enewuser ap-diagnostics
	enewuser ap-monlog
	enewuser ap-pipe-reader
	enewgroup ap-api-server
	enewgroup ap-diagnostics
	enewgroup ap-monlog
	enewgroup ap-pipe-reader
}
