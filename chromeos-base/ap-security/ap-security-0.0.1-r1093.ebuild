# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("7f4a647404118294524345c7e96c027fbe25b925" "27bbeef7e9daad29b7b9e5cc1cc8efb7f9c1f161" "f958ec42ec0b48d867a0b710e7abab809bbd8f90" "c5252546d18d29a02b6bf4be5fa923fdb81413f5" "d4955a9ab18c987bc5e00a029e6c71975f760f82")
CROS_WORKON_TREE=("2dd5f8dd13179fcce13ab9ed36f7b83c4fbd975f" "9adb268adb039670ede06dc531bac3c0a6b29670" "d4e727df87acec3fe30fd218460a90c83c454f73" "9f2a6480239fac94d881c1b7f95698a728ca3c48" "2867d8fe2dae9fa1dc6dae24323c6f4fb280eeb5")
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
