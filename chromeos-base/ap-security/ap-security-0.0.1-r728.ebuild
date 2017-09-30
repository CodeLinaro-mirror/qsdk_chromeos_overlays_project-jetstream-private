# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("58c65f95b39a8daec19b3993c784d13bd1cfaee8" "6ac55f28f8cc3e96abecbe805887895965cdf5f8" "d25f7e97543fe8985d2bbe94db38a243003e424c" "b283e3e1c810607e0fed89f18855433961ea7dc8" "1784541be1d4edabb1a7cb299b02359a7324d064")
CROS_WORKON_TREE=("70c2e785ffb1e214211cf18dab9d8664b420f03d" "fa863b7d2d857f8b682bed6e1caa0cc72dd97c95" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "b2b633514e8be31faee3911d28963cf4cfdc2e69" "3f41246129c0f8b5c1095c2f3655c5847c777438")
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
