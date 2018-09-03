# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("a504beb965b11ae4849d2c063cd9cc225dbce5bb" "89430c3b5db9bf9f965dad268ab76c5e1757d234" "d5ab28fc445e2cd65c61fa843f714095eb57de55" "a6cb60d1508061ec8d5a8f1ecfacde78a1ebdfcd")
CROS_WORKON_TREE=("3cce98a421bc990c08ef9bb34aab72cd5547810d" "3de725c82e0bce2a626310cdc477c22abd889556" "9ce17a8103711cecb16ffd1328b1af4a88e7d81d" "b91844cf92c9517eac45b90ce5a7f9da311cb34a" "97c9d142f24714c23c572ad75fd8880b7a64dc84")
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
CROS_WORKON_SUBTREE=(
	"common-mk buffet"
	""
	""
	""
)

PLATFORM_SUBDIR="net"
DESCRIPTION="Jetstream Networking related daemons"

inherit cros-workon generate-upstart-conditions platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/libbrillo
	chromeos-base/libchrome
	dev-cpp/gflags
	sys-apps/dbus
  "

DEPEND="
	${RDEPEND}
	dev-cpp/gtest
	"

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/ap/net"
}

src_install() {
	insinto /etc/
	doins -r "${S}"/etc/*

	generate_upstart_conditions "${D}/etc/init/"*
	dosbin "${OUT}"/ap-net-monitor
	dobin "${OUT}"/ap-net-ecm-manager
}

src_test() {
	platform_test "run" "${OUT}/ap-net_unittest"
}

pkg_preinst() {
	enewuser ap-net-monitor
	enewgroup ap-net-monitor
}
