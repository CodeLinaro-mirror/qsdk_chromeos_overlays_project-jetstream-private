# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("9852c8c6b6d6803aad162f777b47542ce68590d9" "8d8ed661546bab9fae26d7518359dd3dbcd99376" "f958ec42ec0b48d867a0b710e7abab809bbd8f90" "2c3b0a2289b6c552eba1b230b9bb9dfabbe87526" "5cb3d6fd66b6b1e749e160f0824eb86f1bcf606c")
CROS_WORKON_TREE=("1176b35f98c5001cd90d24c7a4c4544cf7715da4" "bfcdc2ba4a7e83c6674aef5fe6688a7029982927" "d4e727df87acec3fe30fd218460a90c83c454f73" "70ff20c0bc5e183f4a8fcb03d122a7d39d6fc132" "dcf877c4a41d2d5500f510ccbc1f5eeccf0f2e4e")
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
