# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("1200f78d303f980463ff2fcf074acb0cb938f195" "b0cf55bc08acb453fb6106a85d036d7281269539")
CROS_WORKON_TREE=("5b95462aaf1966c13d31042d6703dacb03d52544" "6755712c40159dc728f4bc7d766ad4425446fb31")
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
	chromeos-base/libchrome_crypto
	chromeos-base/libchromeos
	chromeos-base/shill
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
	dosbin "${OUT}"/ap-configure
	dosbin "${OUT}"/ap-controller
	dosbin "${OUT}"/ap-get-setup-setting
	dosbin "${OUT}"/ap-light-control
	dosbin "${OUT}"/ap-monitor
	dosbin "${OUT}"/ap-ui-server
	dosbin "${OUT}"/ap-update-manager
	dosbin "${OUT}"/boostd
	dosbin "${OUT}"/logos
	dosbin "${OUT}"/shill-configure
	dosbin "${OUT}"/upload_logs
	dosbin "${OUT}"/whisper

	# TODO(nathanbullock): Remove once dev/beta channels are using buffet.
	dosbin "${S}"/tools/convert-gcd-configuration.sh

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
	enewgroup ap-controller
	enewgroup leds
}
