# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("e11f6bcc44dffb4a7a03c03708b447b96dbcc50e" "95b044d251aa50ca3fa959a8a7a9286b92904392" "f958ec42ec0b48d867a0b710e7abab809bbd8f90" "605d9658a6e56e19d2d7f13057a14aa713f8c610" "994ae44510f6d09ffb29647c8387de6657dc7fad")
CROS_WORKON_TREE=("7a5fd8bdc0921dca3677bf491f52f91b449ced7e" "0da6ed6db377bd9b6e353a91c99be18d49d7967a" "d4e727df87acec3fe30fd218460a90c83c454f73" "9d280ca5d31ac934ec010ec78cd49d9d32fecc05" "6152dc1039faf4784d4ccfce1c46250e7d8b9a02")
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
