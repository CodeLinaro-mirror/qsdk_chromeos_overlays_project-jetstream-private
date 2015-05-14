# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("cac752a7f84b787d65e2f17bf2a01ef1bbdda9e0" "6ffaabd137715a237c6a04469d812678c598adc8")
CROS_WORKON_TREE=("9be1c10cb2065a248ce564646cd8f2acfc9bf378" "95f277e9b98ba6d62d0e5b01212ef676d9289f18")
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

inherit cros-workon platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/buffet
	chromeos-base/chromeos-minijail
	chromeos-base/libchromeos
	chromeos-base/shill
	chromeos-base/power_manager
	chromeos-base/webserver
	dev-cpp/gflags
	dev-cpp/glog
	dev-libs/glib
	dev-libs/libnl
	dev-libs/openssl
	dev-libs/protobuf
	media-sound/adhd
	net-misc/curl
	net-misc/radsecproxy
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
	dosbin "${OUT}"/ap-av
	dosbin "${OUT}"/ap-configure
	dosbin "${OUT}"/ap-controller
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

	"${S}"/tools/generate-upstart-conditions ${D}/etc/init/*

	insinto /usr/share/ap
	doins "${OUT}"/device_configuration_defaults.pbf

	insinto /usr
	doins -r "${S}"/usr/*

	mkdir ${D}/etc/ap
}

src_test() {
	platform_test "run" "${OUT}/ap-daemons_unittest"
}

pkg_preinst() {
	enewuser ap-controller
	enewuser ap-monitor
	enewuser ap-update-manager
	enewuser dnsmasq
	enewuser hostapd
	enewuser miniupnpd
	enewgroup ap-controller
	enewgroup ap-monitor
	enewgroup ap-update-manager
	enewgroup dnsmasq
	enewgroup hostapd
	enewgroup leds
	enewgroup miniupnpd
}
