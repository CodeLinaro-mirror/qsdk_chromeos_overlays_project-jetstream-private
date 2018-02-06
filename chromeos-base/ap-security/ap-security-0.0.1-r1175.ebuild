# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("a98dbb0bdd339361ee4d0e2b81d5ff29a89c1d69" "c2c54fc07425f2e569cca2c5ce53a2e574a0e83d" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "1641d7dc55b0c7657a09b0f7b10acb90bf0a2b99" "e130b72b0f813280c66d55345e93d253abeafa4f")
CROS_WORKON_TREE=("de2238e107182bd8d41f13b0783bde0e929a2084" "c68127b04bd10de68f16508676cba3b77239ad8a" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "4676debece7ded9d9c0465bd9daebb17c37ca598" "c4101643767ebf29da74a4257ce7f3ce22f8f4e3")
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
