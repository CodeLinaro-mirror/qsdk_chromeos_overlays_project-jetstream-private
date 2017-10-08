# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("c4c4b3027670c8bddd1d52ecd603edbb84c03eb4" "b5637d57f7f8629231607e05d598cac3f0323203" "d25f7e97543fe8985d2bbe94db38a243003e424c" "0870d0a4c06b705d09752d48888cc855dd7ba678" "0ab1658b615de6a17a62ca1820d69d55d8ba1ff8")
CROS_WORKON_TREE=("812caf5bf0f27238f76395981b6d11c38921e3a6" "5d1680c1846cfd920b7371121e2118db1855b2c6" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "4ed29c3365b4f4b3e0eb5172f291406307880260" "3dfc87ad178c4d08e0f8f47b99b3542f37370282")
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
