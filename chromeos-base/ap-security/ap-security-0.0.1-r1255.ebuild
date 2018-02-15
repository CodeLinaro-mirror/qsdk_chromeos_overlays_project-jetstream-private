# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("10d2eab57357ee7753f04d3c217fed1b36f6abec" "aebb0c5973afc0bdf999d0572451b43f25dd32f4" "9d9dd78dea7b0a62689baf2859e133320bcfcd1f" "60c11572cb185a013bec2b33e7e67cd5e42ae7e5" "3fb7f074689e92d3391caeceef427898953d2be0")
CROS_WORKON_TREE=("b26f2aecee409b882c9567f2a5466fcea9b2fc9c" "cec4a29cf348f2a55fdd6611a2f32d0f11ea4c7f" "22f4795e7daa0fb6038bbd946fac4c7da0fd5b77" "19e613de53ffa39523178df9ff15e01ebdf38407" "66f7932a58db37ebdf4bb21e707f7d3e45b7e162")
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
