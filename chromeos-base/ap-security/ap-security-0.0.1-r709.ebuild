# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("2e7c4ea067186690aeeabf23756d360f1b18aa02" "e5132672d5cf1c3a9e2798fde03385dec96551d3" "d25f7e97543fe8985d2bbe94db38a243003e424c" "ff491e61087dbf2cb98a6701c3080f0b223bc7ca" "b5cc928ed17ff1c58bbf3bcef349218ba64e7fed")
CROS_WORKON_TREE=("e0e0e0328546239d3a8574297f8f16f65dee1437" "cbe0f9c3d34ac578180ce600151eadeb5292194f" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "f7447eb68e43d4b71a0fdd9d80c351fb7731d49d" "9112b412fb60f8799377403ba74747cd18d1f29a")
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
