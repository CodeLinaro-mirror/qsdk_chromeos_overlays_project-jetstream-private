# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("740fe7a12e78c44d85e2181bcbac04256f5f9e38" "c1e57907cc68cd26a47f0894cd3049cd1e81666d" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "2c6995e3db01a72b644cdc1a86ca1e1ad4e415d3" "a6aad1a3341de6d47e52b3936308f038ed61f317")
CROS_WORKON_TREE=("ffa4888850cc1fc33dd56ac17dab3f73a1999101" "e29f7cbbb84f07c929c4d6d3d616858b899528d2" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "2327d343d8c423515f0908411562f123955fe471" "9d87f00769d0e483e4523257b5a49d21027254ba")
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
