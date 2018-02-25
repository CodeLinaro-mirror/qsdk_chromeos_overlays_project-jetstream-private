# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("13550a4005c8372d2ef99fdf5c6348b9163ecf09" "6773939af7ff2a3c67127ddf8ceb48e23b043edd" "9d9dd78dea7b0a62689baf2859e133320bcfcd1f" "3544383ea95213234b136dd3347cc486f41c607c" "c24f342a5d527e1af856624198cba5f7fc3fd623")
CROS_WORKON_TREE=("b6561adab6bc9083d453f88e55ec65cc546d4d18" "ea34cde3af5e80689e1d20be9af5a2d1bfd34acf" "22f4795e7daa0fb6038bbd946fac4c7da0fd5b77" "3776ad19983b92eb746ba0d2b2b3d9ad353fc5dc" "d051e50f54558f3d0747e95baa57a01d0b45f134")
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
	chromeos-base/webserver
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
