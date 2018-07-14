# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("512f0f64702f5a252817ec9224a2a74f86a0bd90" "5918c550ea6493cfae5c678d22173b5eb0a39cc1")
CROS_WORKON_TREE=("85db6764c18b2cd6e849d2c5e5cd3138c23f3563" "0e842e2a8725fbc367d39907ea4f715f6b64a625")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap"
)
CROS_WORKON_SUBTREE=(
	"common-mk"
	""
)

PLATFORM_SUBDIR="net"
DESCRIPTION="Jetstream Networking related daemons"

inherit cros-workon platform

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
}

src_test() {
	platform_test "run" "${OUT}/ap-net_unittest"
}

pkt_preinst() {
	enewuser ap-net-monitor
	enewgroup ap-net-monitor
}
