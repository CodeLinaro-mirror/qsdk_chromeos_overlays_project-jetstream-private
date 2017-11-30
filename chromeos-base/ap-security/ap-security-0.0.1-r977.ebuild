# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("552d4e898f471be0f69b7a1266f10959be6fa56a" "24f13431598a1798dd21fccd32859d5a8e53100d" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "a70db7bc7b192a2b6e3f68bbfaaf79fb2f06becb" "3919965143572ca1d17eb79bddc2bc406dfb9443")
CROS_WORKON_TREE=("a001148cf7f1160e3157cd3ede830aa3d9689aa0" "e82583fd820c1eee4489c50fb3ee76e020d2a464" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "2bed21d53995eaf902ecd6b5bd6041b1d1aaf2ae" "2a8366bbcae353122d4716df98f703aac69f2a50")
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
