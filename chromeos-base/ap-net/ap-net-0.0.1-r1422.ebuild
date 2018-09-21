# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("13f4f32e79830c2aa492b9fb489bf940ba1009a7" "aee595a02837b5e155a97e37b23dce111f935a4d" "e29f2a13f30edde856bac4f1dc5b6d9ff5494482" "0d99f45878972738d927602f6c508090487646df")
CROS_WORKON_TREE=("db103a9dd2c79eed8075b58d7c1c4484354a1683" "767a039abbfa6790376528cf4fb38c62081b9abd" "7a0dd87fcfe341b97ce32f88ff2c1f97f0013af9" "aaf12395a728363a2ef7b40baeb91e171e0d5391" "de4336bc1e68c7ca285254b88935684803e350e8")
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
