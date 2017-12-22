# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ec0add43e081901c7c5394d23f9d6d806bdb30d1" "8d8ed661546bab9fae26d7518359dd3dbcd99376" "f958ec42ec0b48d867a0b710e7abab809bbd8f90" "2c3b0a2289b6c552eba1b230b9bb9dfabbe87526" "1aa7c98291003d22a70600c6004e8eb43d9f6613")
CROS_WORKON_TREE=("fe80dbe626ea9d9c4dcaec02e4d035e00831254e" "bfcdc2ba4a7e83c6674aef5fe6688a7029982927" "d4e727df87acec3fe30fd218460a90c83c454f73" "70ff20c0bc5e183f4a8fcb03d122a7d39d6fc132" "6658d7c7ab56fb56974e6d9c83af68263e569309")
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
