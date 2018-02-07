# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("a98dbb0bdd339361ee4d0e2b81d5ff29a89c1d69" "b18857d3bd0ffc8d11b02a7d277f899871a28fe1" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "1641d7dc55b0c7657a09b0f7b10acb90bf0a2b99" "dc6d303100808041f2b616726bbcdb574a5179c0")
CROS_WORKON_TREE=("de2238e107182bd8d41f13b0783bde0e929a2084" "7a252a4f0b8565c67f8f5ecb373b27294fc8d9ea" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "4676debece7ded9d9c0465bd9daebb17c37ca598" "950b08121573f6d75ae4101b43e5a4ee8ab8f655")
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
