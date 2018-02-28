# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ee7ade30f447d01bac853a7a81bf5c6d5d777fe3" "5338e7157f6ca698fbb6e90acf6ac25bff94c68a" "9d9dd78dea7b0a62689baf2859e133320bcfcd1f" "3544383ea95213234b136dd3347cc486f41c607c" "c4816a3f30948483417b68e5625113876b994a04")
CROS_WORKON_TREE=("77f04d3c19ab6f6162e0746161d7c3d380db76bf" "8f2f8801b3b44b3b24fe0c1a8a1c57a8ece67aa3" "22f4795e7daa0fb6038bbd946fac4c7da0fd5b77" "3776ad19983b92eb746ba0d2b2b3d9ad353fc5dc" "bc564d4416187f7471a5c2d95ff464fb3b9f61f8")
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
