# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("2988f535b6db1534fe5464b72348fbf6a20a9b0b" "5c1ad925bfca04e5077be85442a2b39b86885b5b" "c6a24801e974e3b747bf3ac58c1da7405078a66c" "ee1e8d1c9fdf222385d43d992f6191a1047587d3")
CROS_WORKON_TREE=("40ab53d9ef551bb17395c842c3f0ab6a3202b178" "05d64b8da7cb0162d71fe2f79b1621bd661aeaf2" "ca4d35a82b823a65d2011cfa05b190b943e029a4" "bdd09382a6e8876dbc4d77fb223844ee462d7e0d")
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
	dosbin "${OUT}"/ap-pipe-reader

	insinto /etc/
	doins -r "${S}"/etc/*

	generate_upstart_conditions "${D}/etc/init/*"
}

src_test() {
	platform_test "run" "${OUT}/ap-infra_unittests"
}

pkg_preinst() {
	enewuser ap-api-server
	enewuser ap-diagnostics
	enewuser ap-pipe-reader
	enewgroup ap-api-server
	enewgroup ap-diagnostics
	enewgroup ap-pipe-reader
}
