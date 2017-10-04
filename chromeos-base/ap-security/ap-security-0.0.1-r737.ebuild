# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("a0cbb19dfc35d23ceda49290195de06e765f0e65" "96d4a053cea760cd99d7d9d3b4d6a6a83d0409f5" "d25f7e97543fe8985d2bbe94db38a243003e424c" "71cde4b0d27ad076aee9e237f969de072dc05c2f" "1dc7abcf4477737ad763a85c710c5d5318a710d8")
CROS_WORKON_TREE=("fb074ee22261819c95fb531041ba3ddf6292c1f0" "588f96aab842fd82549af55331a8072b025c4b5f" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "e5dcb0625986ae411ab5d8cc40b9c87e9b2ffdb9" "e7f67e9d81d47a8f6046794736b8bfa3ffa239a2")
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
