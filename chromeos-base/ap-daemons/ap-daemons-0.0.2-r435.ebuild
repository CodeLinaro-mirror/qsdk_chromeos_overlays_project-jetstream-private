# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("6b8a4bfe7aaf536f21e503ac899a3da350e92ec4" "a8f2e44e59e6bfb1100105f60df46af4e16304c4")
CROS_WORKON_TREE=("c1b9583e2080066e421808804c80b83012f43e2c" "a4d1e787d3aa6b432070eedc5b65b61fad6d58ed")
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

# TODO(kemp): Disable this when the talk build is fixed or removed.
CROS_WORKON_CLANG=0

DESCRIPTION="WiFi Access point daemons"

inherit cros-workon platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test ap-buffet"

RDEPEND="
	ap-buffet? ( chromeos-base/buffet )
	chromeos-base/chromeos-minijail
	chromeos-base/libchromeos
	chromeos-base/shill
	chromeos-base/webserver
	dev-cpp/gflags
	dev-cpp/glog
	dev-libs/glib
	dev-libs/jsoncpp
	dev-libs/libnl
	dev-libs/openssl
	dev-libs/protobuf
	net-misc/curl
	net-misc/socat
	sys-apps/dbus
	sys-apps/iproute2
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
	dosbin "${OUT}"/gcd
	dosbin "${OUT}"/gctl
	dosbin "${OUT}"/watcher
	dosbin "${OUT}"/whisper

	dosbin "${OUT}"/ap-api-server
	dosbin "${OUT}"/ap-configure
	dosbin "${OUT}"/ap-controller
	if [[ -e "${OUT}"/ap-get-setup-setting ]]; then
		dosbin "${OUT}"/ap-get-setup-setting
	fi
	dosbin "${OUT}"/ap-monitor
	dosbin "${OUT}"/boostd
	if [[ -e "${OUT}"/generate-setup-psk ]]; then
		dosbin "${OUT}"/generate-setup-psk
	fi
	dosbin "${OUT}"/logos
	dosbin "${OUT}"/shill-configure
	dosbin "${OUT}"/upload_logs

	dosbin "${S}"/usr/sbin/*

	exeinto /usr/www/cgi-bin
	doexe "${S}"/www/cgi-bin/*.cgi

	insinto /etc
	doins "${S}"/gcd/apkeys.default

	insinto /etc/ap-controller
	doins "${S}"/controller/ap-controller.sh

	insinto /etc/init
	doins "${S}"/etc/init/*

	insinto /etc/dbus-1/system.d
	doins "${S}"/etc/dbus-1/*

	insinto /etc/buffet/commands
	doins "${S}"/etc/buffet/commands/*

	insinto /etc/buffet/states
	doins "${S}"/etc/buffet/states/*

	insinto /usr/share/ap
	doins "${OUT}"/defaults.pbf
	doins "${OUT}"/device_configuration_defaults.pbf

	mkdir ${D}/etc/ap
	if use ap-buffet; then
		touch ${D}/etc/ap/use-buffet
	fi
}

src_test() {
	platform_test "run" "${OUT}/ap-daemons_unittest"
}

pkg_preinst() {
        enewuser ap-controller
        enewgroup ap-controller
}
