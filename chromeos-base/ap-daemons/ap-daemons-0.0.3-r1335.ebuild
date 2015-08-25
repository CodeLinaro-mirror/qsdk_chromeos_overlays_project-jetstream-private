# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("5deacc703881caaaaa5fbaf8cb81cba5c1df21b8" "14be66112409d30844bc81faa651081d2c3c13f4")
CROS_WORKON_TREE=("1440996879b9973e604a30d2d1df602722784f76" "4741b3f33cef53a62d3e64bf152c0d2da923128a")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap-daemons"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap-daemons"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap-daemons"
)

PLATFORM_SUBDIR="ap-daemons"

DESCRIPTION="WiFi Access point daemons"

inherit cros-workon generate-upstart-conditions platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/attestation
	chromeos-base/buffet
	chromeos-base/chromeos-minijail
	chromeos-base/libchromeos
	chromeos-base/shill
	chromeos-base/power_manager
	chromeos-base/update_engine
	chromeos-base/webserver
	dev-cpp/gflags
	dev-cpp/glog
	dev-libs/glib
	dev-libs/libnl
	dev-libs/openssl
	dev-libs/protobuf
	media-sound/adhd
	net-misc/curl
	net-misc/socat
	sys-apps/dbus
	sys-apps/iproute2
	virtual/jetstream-platform-support
	!<chromeos-base/chromeos-ap-0.0.2
	"

DEPEND="
	${RDEPEND}
	dev-cpp/gtest
	"

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/ap-daemons"
}

src_install() {
	dosbin "${OUT}"/ap-api-server
	dosbin "${OUT}"/ap-attestation-client
	dosbin "${OUT}"/ap-av
	dosbin "${OUT}"/ap-configure
	dosbin "${OUT}"/ap-controller
	dosbin "${OUT}"/ap-diagnostics
	dosbin "${OUT}"/ap-get-setup-setting
	dosbin "${OUT}"/ap-light-control
	dosbin "${OUT}"/ap-monitor
	dosbin "${OUT}"/ap-ui-server
	dosbin "${OUT}"/ap-update-manager
	dosbin "${OUT}"/shill-configure
	dosbin "${OUT}"/speed-test
	dosbin "${OUT}"/whisper

	insinto /etc/
	doins -r "${S}"/etc/*

	generate_upstart_conditions "${D}/etc/init/*"

	insinto /usr/share/ap
	doins "${OUT}"/device_configuration_defaults.pbf

	insinto /usr
	doins -r "${S}"/usr/*

	mkdir -p ${D}/etc/ap
}

src_test() {
	platform_test "run" "${OUT}/ap-daemons_unittest"
}

pkg_preinst() {
	enewuser ap-api-server
	enewuser ap-controller
	enewuser ap-diagnostics
	enewuser ap-monitor
	enewuser ap-update-manager
	enewuser dnsmasq
	enewuser hostapd
	enewuser miniupnpd
	enewgroup ap-api-server
	enewgroup ap-controller
	enewgroup ap-diagnostics
	enewgroup ap-monitor
	enewgroup ap-update-manager
	enewgroup dnsmasq
	enewgroup hostapd
	enewgroup leds
	enewgroup miniupnpd
}
