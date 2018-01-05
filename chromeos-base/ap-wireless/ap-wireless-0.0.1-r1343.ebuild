# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("2facb026e69de03835f66825d1e4d863cc7f1af1" "c49af74327d614c99130b8fbd8d17ab53a7de30d" "5aef58e8248e9a2ef6a802c5a73ed2e3d02340bf" "2dde1b383d7b22c40f7798264e2e9520ab60f0de")
CROS_WORKON_TREE=("afac0b8723fb2a70450c8ce028102f9bde7b8618" "fb4aaf252d69358de2ddec6911487cd26df90d54" "c76980bb07c96433a1e66e20b83a95b700a22368" "6645abf1d6c00b1ca7597a85abd1e51f9e1e27c7")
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
