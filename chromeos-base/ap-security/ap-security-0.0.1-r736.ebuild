# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("a0cbb19dfc35d23ceda49290195de06e765f0e65" "1db7b2522b1d2d785e40a04996ec269003046e5c" "d25f7e97543fe8985d2bbe94db38a243003e424c" "71cde4b0d27ad076aee9e237f969de072dc05c2f" "1f027fd1a941e9d651cf3bf0cd72ba3da67a3c8b")
CROS_WORKON_TREE=("fb074ee22261819c95fb531041ba3ddf6292c1f0" "0faabdcffebe1b771cde35040906ac51f7507ccb" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "e5dcb0625986ae411ab5d8cc40b9c87e9b2ffdb9" "5053c04fdab702f2c0cb9b41b17facd4b7db7cbf")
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
