# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("71df93ac1063f370c69bf5e055d208ec9b886bfd" "abcbc097d0d5f0d78648f855a7789b1d77a9ebb6" "d25f7e97543fe8985d2bbe94db38a243003e424c" "aa4ced630fbdbc15b47a3336ec6a697f161461df" "af1c8a12ca8887d44b014ef061677c4eb5fa1df4")
CROS_WORKON_TREE=("deaddbd99aa8b16f098d64391c943a1ee4a2ee9a" "2f00dd1346307025a54fb694ebcdd4a8aa39c624" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "a5f38ca2da2757a2ed182c78bd4b7dcfe926e3fd" "03f97ffed6be1bcbb88a8226b30b0fe2163a4d17")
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
