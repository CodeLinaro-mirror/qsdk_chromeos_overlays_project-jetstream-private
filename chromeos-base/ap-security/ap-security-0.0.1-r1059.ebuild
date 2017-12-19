# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("c2c14d3a3b4d6ebeffc45bc4a4c8feb557b920fe" "b5258b678b46985b4176c90d9a2c1f88440902cd" "f958ec42ec0b48d867a0b710e7abab809bbd8f90" "60a6bbb7f9ed87bf5aba2701bb7e8307c90e27c3" "cfe353dca283c3ecfb5f821ef30a404ec31782f3")
CROS_WORKON_TREE=("11431265c39cb71c293227709fec55bbf4812e2a" "8a88a3221f88373af78043967e79fa3c6ff8702f" "d4e727df87acec3fe30fd218460a90c83c454f73" "d2e7f65a84a63ae5c873436396effb5ce5f34721" "7030f89e7cf1329515554e0bbbe009670336c2ef")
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
