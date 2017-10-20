# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("7ccc8486f9dac5e3ccd81bc2b2dc1bca9bd0ab5f" "ecc4acb2c21b66b739366bb547a6df9a22af045f" "d25f7e97543fe8985d2bbe94db38a243003e424c" "d4acc088d48405e563782421007f7a9901a1c4a4" "9d5949c0231dee691ac9b01516529e1f3ee1b97f")
CROS_WORKON_TREE=("d403434f22944892b180906f3c759f2a67c37076" "9bc838a214043e02f0adb939e6a647fddf3d8073" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "d02919d11befe23130f406e55caee0bb5bbfc554" "c3835ab0ef6bd717a23f6872b8fef1730efe621f")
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
