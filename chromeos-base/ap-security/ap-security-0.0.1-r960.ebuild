# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("36ca89db0bcb33229aa71e530612bf43f949c6e1" "5b6e37721a07a2651ffaadee08110c25e47f47ff" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "0783739ca720d718468039b9a9b7429a4e5bb833" "8955db6c43ba3a91e7df98e24499d22b3e6d0fb1")
CROS_WORKON_TREE=("4bbccdd95fdb16f14ccc84a2402be5da60c2e769" "430e9091bbae17841a8e00b989052d3fd728d991" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "8671b49c7f2e8794db2c7a14f7ffdf6183344378" "f81fb03c794c30ca7d867ac309ff3b7f118c11c4")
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
