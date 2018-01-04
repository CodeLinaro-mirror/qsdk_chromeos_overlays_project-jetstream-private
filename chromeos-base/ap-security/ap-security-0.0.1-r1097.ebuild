# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("e4b2814adcdd170a7d56e70f7a62ec5f6d6f52a0" "27bbeef7e9daad29b7b9e5cc1cc8efb7f9c1f161" "f958ec42ec0b48d867a0b710e7abab809bbd8f90" "cc08285610cf6d03a688de4418cbc325318ad0d4" "d4955a9ab18c987bc5e00a029e6c71975f760f82")
CROS_WORKON_TREE=("2036732eafa2267d87b9803894fbc7be0cfe5e70" "9adb268adb039670ede06dc531bac3c0a6b29670" "d4e727df87acec3fe30fd218460a90c83c454f73" "96b95153bcf665e15cf0a19fdd5f161b80bb10ed" "2867d8fe2dae9fa1dc6dae24323c6f4fb280eeb5")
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
