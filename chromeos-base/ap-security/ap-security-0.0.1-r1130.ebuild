# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ec57d5c9a8f33f1fc1a015ae7e55792aa7410315" "c1e57907cc68cd26a47f0894cd3049cd1e81666d" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "2c6995e3db01a72b644cdc1a86ca1e1ad4e415d3" "eb5d179a70fff55d32d28fea042baee2439b1c69")
CROS_WORKON_TREE=("2d1192a7ecb4e2d2361ffc49910c7e49b8b72097" "e29f7cbbb84f07c929c4d6d3d616858b899528d2" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "2327d343d8c423515f0908411562f123955fe471" "7c02d9f194cf463a7b63dbf41bf5e9f0d6f2c48f")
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
