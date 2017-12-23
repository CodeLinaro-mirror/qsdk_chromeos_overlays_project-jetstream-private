# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("c12468e63c2a2e704436d23a5a66abad80024d61" "0ffe688ce091b6ebbc557e40256bf8bbc46bf836" "f958ec42ec0b48d867a0b710e7abab809bbd8f90" "963e7683eff3350d579dde16bde53a7d276b4a91" "136f5831104c04bb7ba6fc1b5d027c0fc3d3c9d7")
CROS_WORKON_TREE=("3e20b8082cb3c004a43bea11312ee4dd50bbc63b" "133ed34f1cdc0b782c9a14140750a7b5416c4028" "d4e727df87acec3fe30fd218460a90c83c454f73" "a7d399349cd27351cfc37a3b494bae97a6a0c804" "08bca3c0de947ed5c58a1887fc28f9889d07ffff")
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
