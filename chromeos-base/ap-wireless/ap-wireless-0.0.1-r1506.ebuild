# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("9f9b8992273f746f8e57f66c1c6c5fb0380c0165" "6879197daccdb26f61b5eae7a5de6f78f5b12e4a" "9c83787162ef9d7b707f1a6bf652506534f5ac1b" "0f6f62d76c2ade0bcf4e0ef6f2e803d05aa9373f")
CROS_WORKON_TREE=("cd14d82e9aa67219e635f8f720236380e8c48ed7" "d4b7f0f6a31d6b03c04be90491479d64e81e20e1" "bcda22978ff83057c994778e4b369b388f2fecfd" "68c455011dd4dda455d824bec1f1cb49cae05e20")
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

PLATFORM_SUBDIR="wireless"

DESCRIPTION="Jetstream wireless radio configuration and monitoring daemons"

CROS_GO_BINARIES=(
	"chromeos/ap/ap-wifi-diagnostics"
)

CROS_GO_TEST=(
	"chromeos/ap/..."
)

inherit cros-workon generate-upstart-conditions platform cros-go user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/libbrillo
	chromeos-base/shill
	chromeos-base/webserver
	dev-cpp/gflags
	sys-apps/dbus
	"

DEPEND="
	${RDEPEND}
	dev-cpp/gtest
	dev-go/dbus
	dev-go/fsnotify
	"

src_compile() {
	platform_src_compile

	cros-go_src_compile
}

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/ap/wireless"
}

src_install() {
	insinto /etc/
	doins -r "${S}"/rootfs_overlay/cros/etc/*

	generate_upstart_conditions "${D}/etc/init/"*

	dosbin "${OUT}"/ap-group-manager
	dosbin "${OUT}"/ap-group-monitor
	dosbin "${OUT}"/ap-wireless-optimizer
	dosbin "${OUT}"/ap-wifiblaster-daemon
	dosbin "${OUT}"/wifiblaster

	cros-go_src_install
}

src_test() {
	cros-go_src_test

	platform_test "run" "${OUT}/ap-wireless_unittest"
}

pkg_preinst() {
	enewuser ap-group-manager
	enewuser ap-wireless-optimizer
	enewuser ap-wifi-diagnostics
	enewgroup ap-group-manager
	enewuser ap-group-monitor
	enewgroup ap-wireless-optimizer
	enewgroup ap-wifi-diagnostics
	enewgroup ap-group-monitor
}
