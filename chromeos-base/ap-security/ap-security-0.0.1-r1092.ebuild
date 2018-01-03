# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("4e914f07f5bbd942a0357e6278ff5f61bebb96a0" "27bbeef7e9daad29b7b9e5cc1cc8efb7f9c1f161" "f958ec42ec0b48d867a0b710e7abab809bbd8f90" "48a1fb2da5b480198f5723a3a065d591da04a899" "aff26122ce9d5a9af8038bd23cdee074cc1f692c")
CROS_WORKON_TREE=("62a062ce9d5731c7518a1208d1c5f69909d3a3d6" "9adb268adb039670ede06dc531bac3c0a6b29670" "d4e727df87acec3fe30fd218460a90c83c454f73" "f113df03090e4c6a1f62f3b94cc6729e47d04301" "b4fb6000cf2d3c2138b453aff11e70524af7a9be")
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
