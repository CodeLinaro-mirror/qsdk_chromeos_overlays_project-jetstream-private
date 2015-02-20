# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("cd9925ea700bd4448b08eb0ad796616a0c2db4ac" "8e97151986a45d467456ddce92dd4ca8478943dc")
CROS_WORKON_TREE=("6a0f2e4e843d76863662ee308dbf9323d42f8d9f" "633363d74bd1b84804d79aaad80533d8c811da7d")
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
	chromeos-base/webserver
	dev-cpp/gflags
	dev-cpp/glog
	dev-libs/glib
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
	dosbin "${OUT}"/ap-api-server
	dosbin "${OUT}"/ap-configure
	dosbin "${OUT}"/ap-controller
	dosbin "${OUT}"/ap-get-setup-setting
	dosbin "${OUT}"/ap-monitor
	dosbin "${OUT}"/boostd
	dosbin "${OUT}"/logos
	dosbin "${OUT}"/shill-configure
	dosbin "${OUT}"/upload_logs
	dosbin "${OUT}"/whisper

	dosbin "${S}"/usr/sbin/*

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
	doins "${OUT}"/device_configuration_defaults.pbf

	mkdir ${D}/etc/ap
}

src_test() {
	platform_test "run" "${OUT}/ap-daemons_unittest"
}

pkg_preinst() {
	enewuser ap-controller
	enewgroup ap-controller
}
