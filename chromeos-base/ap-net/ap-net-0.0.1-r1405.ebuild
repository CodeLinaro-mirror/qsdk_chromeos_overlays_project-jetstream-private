# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("3333083b2e1809d9fceea5f50089a485230b7a18" "8ae78491ffba70859f83130db274343ae8168747" "e29f2a13f30edde856bac4f1dc5b6d9ff5494482" "b172b6b7499ee955621401321a0b4c308d73ac74")
CROS_WORKON_TREE=("7c4b4867ed7cedcdb8a8e0b52359477450d4fac8" "3de725c82e0bce2a626310cdc477c22abd889556" "a99544aae373fd2cb809e0f0d14a4ceb803d0716" "aaf12395a728363a2ef7b40baeb91e171e0d5391" "12d630a39cdac095c2c5c3830fc968d84eb923f6")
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
	chromeos-base/metrics
	chromeos-base/shill
	chromeos-base/webserver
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
	dobin "${OUT}"/ap-net-acc-manager
}

src_test() {
	platform_test "run" "${OUT}/ap-net_unittest"
}

pkg_preinst() {
	enewuser ap-net-monitor
	enewuser ap-net-acc-manager
	enewgroup ap-net-monitor
	enewgroup ap-net-acc-manager
}
