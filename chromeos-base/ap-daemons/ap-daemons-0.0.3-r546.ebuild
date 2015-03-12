# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("b8eea19b9332b527393981fafd96d3d8bc5714af" "538602142d6734e969a7f7a169aae8bbd5b49bc0")
CROS_WORKON_TREE=("107aa0b9dc4907036e36d828aa7e1885937c3255" "a16fc162ffd341cb501598260f7b1a9e6072aaba")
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
