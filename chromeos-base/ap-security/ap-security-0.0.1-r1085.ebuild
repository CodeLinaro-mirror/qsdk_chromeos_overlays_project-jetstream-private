# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("7da1d3f829c717aae13996e2d5fabf01912255b6" "dc5e9362c84e51b451118d9250bf4a48f01759a0" "f958ec42ec0b48d867a0b710e7abab809bbd8f90" "963e7683eff3350d579dde16bde53a7d276b4a91" "c52d19f245e9066d62b25ed45c1baccf2b1fee0d")
CROS_WORKON_TREE=("559c1d44913e3ec82f60e6b7dd3b446dc32140e7" "f4bae8f18ebd848e32a1153055e975cfe8d53b2b" "d4e727df87acec3fe30fd218460a90c83c454f73" "a7d399349cd27351cfc37a3b494bae97a6a0c804" "ef948c0dfa15cf426f222b5c6209f70aaa76c8c7")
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
