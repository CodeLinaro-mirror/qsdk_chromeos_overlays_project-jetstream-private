# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("8c4b2c6b54da967bb5cff8b5f5467559aa1027e2" "5ac320daed4080c208edfd2663eb535aa6df36c4" "f45d4a536b98c4b9c5e02e50043e26633baf267c" "849268ec72b38ed68dbab86203f8af848bab6c28")
CROS_WORKON_TREE=("5d76066514dca6a32e833620a997a659f7fb2fd0" "9497e74352fff1e2b361dd89d743999dc8aec806" "136d6e3aaf8e71c77d67412dcfdedf0209c4cd05" "762def9a15214e6fc2f80a2ff13b4d07a70994e8" "8b91727acbde3a11d0d052acb60c4fbcc847898b")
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
# TODO(crbug.com/809389): Avoid directly including headers from other packages.
CROS_WORKON_SUBTREE=(
	"common-mk buffet"
	""
	""
	""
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

	dosbin "${OUT}"/ap-backhaul-manager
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
	enewuser ap-backhaul-manager
	enewuser ap-wireless-optimizer
	enewuser ap-wifi-diagnostics
	enewuser ap-group-monitor

	enewgroup ap-group-manager
	enewgroup ap-backhaul-manager
	enewgroup ap-wireless-optimizer
	enewgroup ap-wifi-diagnostics
	enewgroup ap-group-monitor
}
