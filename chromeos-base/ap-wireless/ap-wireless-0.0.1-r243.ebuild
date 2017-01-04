# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("2c8a6810cef9f8f53cf261ada0d65c1da64b988d" "7a7d79adf225e9e25a8424ff6e598f0a9a234ab8" "a2e98c88a1a44e4a05a45a6abe6b82021a4d5c3b")
CROS_WORKON_TREE=("5d0549eb143e5fecb50a43f1ea187f54bb435d99" "77252ca3c98c1b295f8a725d590ca8b51d934420" "48be1734530b096782f3c519e63a5c7cd5d54de4")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap"
	"platform/ap/wireless"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap"
	"chromeos/ap/wireless"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap"
	"${S}/platform/ap/wireless"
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
	chromeos-base/ap-monlog
	chromeos-base/libbrillo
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
	doins -r "${S}"/etc/*

	generate_upstart_conditions "${D}/etc/init/*"

	dosbin "${OUT}"/ap-wireless-optimizer

	cros-go_src_install
}

src_test() {
	cros-go_src_test

	platform_test "run" "${OUT}/ap-wireless_unittest"
}

pkg_preinst() {
	enewuser ap-wireless-optimizer
	enewuser ap-wifi-diagnostics
	enewgroup ap-wireless-optimizer
	enewgroup ap-wifi-diagnostics
}
