# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("d3167626ae51b4fe5d0ca0eb10680ae3fe228f42" "abcbc097d0d5f0d78648f855a7789b1d77a9ebb6" "d25f7e97543fe8985d2bbe94db38a243003e424c" "aa4ced630fbdbc15b47a3336ec6a697f161461df" "06fe273d4ba363d2c6edf81b8f1acb004fb9a936")
CROS_WORKON_TREE=("c6fb3d8f49f1fbb8d6adbd7f50a5b3385635bf18" "2f00dd1346307025a54fb694ebcdd4a8aa39c624" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "a5f38ca2da2757a2ed182c78bd4b7dcfe926e3fd" "3ac8d33ac25f24134e5c178f3fced2245e601dfa")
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
