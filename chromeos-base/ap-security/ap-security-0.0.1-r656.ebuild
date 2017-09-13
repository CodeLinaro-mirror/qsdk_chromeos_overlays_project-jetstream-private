# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("8e7f18229f3402bc6c85712a73bd2c65b46d7bb3" "c888173d8d123a6c83e3bfb1cb84fbf3a674065e" "d25f7e97543fe8985d2bbe94db38a243003e424c" "c6a24801e974e3b747bf3ac58c1da7405078a66c" "18726d619d19de38d94c9c38b147ff39bf5d023b")
CROS_WORKON_TREE=("36647bf97bf8a497227c9cd8e1e4ce282dcc6925" "288041b32444a0a8d801b6e64f3a4cff5cb905e5" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "ca4d35a82b823a65d2011cfa05b190b943e029a4" "9c9b5d4573d8115746a130958a693e9f32573740")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap"
	"platform/ap/security"
	"platform/ap/wireless"
	"platform/ap-daemons"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap"
	"chromeos/ap/security"
	"chromeos/ap/wireless"
	"chromeos/ap-daemons"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap"
	"${S}/platform/ap/security"
	"${S}/platform/ap/wireless"
	"${S}/platform/ap-daemons"
)

PLATFORM_SUBDIR="security"

DESCRIPTION="Jetstream security daemons and scripts."

inherit cros-workon platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/libbrillo
	chromeos-base/libchrome
	chromeos-base/metrics
	chromeos-base/shill
	dev-libs/re2
	sys-apps/dbus
	"

DEPEND="${RDEPEND}"

src_compile() {
	platform_src_compile
}

src_unpack() {
	local root="${S}"
	platform_src_unpack
	S="${root}/platform/ap/security"
}

src_install() {
	insinto /etc/
	doins -r "${S}"/etc/*
}

src_test() {
	platform_test "run" "${OUT}/ap-security_unittest"
}
