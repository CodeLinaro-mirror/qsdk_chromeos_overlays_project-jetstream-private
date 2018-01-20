# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("09f466434cdc8f4182df9405612b2e211393cabe" "32a7a814e8bcfa04abc723930a12e74d36aa9fac" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "872dbb685974b6426e9e89badd588d34c321fca8" "3a532c41d9a7e4d276387fe17f40adf8646b3258")
CROS_WORKON_TREE=("891a08d264d364bc822b93141a15898ca41cbc35" "e0f09a484d19dea64a0e0cd35a8a2a1314fcb51c" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "e8774d5f4a9a74c64ef0561c48724a63e82d380a" "b92f8260bfaa06389da1f4d7b791ad2a6916a9e7")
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
