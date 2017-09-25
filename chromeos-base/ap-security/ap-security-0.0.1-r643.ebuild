# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("0cebd2e9b6f634f6e6483aa4b678dcf59387731d" "3628d586a43d4b7414e6ed436b28b57538eb6247" "d25f7e97543fe8985d2bbe94db38a243003e424c" "aa4ced630fbdbc15b47a3336ec6a697f161461df" "b154fdfe6227afa883ac6b7c4dfa35bfdc57bb69")
CROS_WORKON_TREE=("1d09d8dbde55caaa2bb8d9429cd63b30418e067e" "25ce39e5ec2c131dab42a97412cbdcdecd729631" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "a5f38ca2da2757a2ed182c78bd4b7dcfe926e3fd" "bf05f9b19739ca0e7d31efcc637b0ae045b12ee0")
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
