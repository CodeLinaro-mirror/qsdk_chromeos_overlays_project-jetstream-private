# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("aaec174101a698d7f48b47af29ffe807e6b82f58" "ff7ef775410ee51bfe536c6802f92c7d9c864735" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "2c6995e3db01a72b644cdc1a86ca1e1ad4e415d3" "7599a09cf941a87ab25a6f8ff3dc991ef78fbe0b")
CROS_WORKON_TREE=("bed2fc6336e026c32bd2c7477501cb0ac8f7a2a4" "dfa822beb25d60d83090772518484f690711da13" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "2327d343d8c423515f0908411562f123955fe471" "8ef31269c5ff02d6d7f0b4c8d15608719a88bc90")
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
