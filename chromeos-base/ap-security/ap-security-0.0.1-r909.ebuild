# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("9b1fb46dd7d8d9cacb14582b0ea181bc66e31bfa" "4cdcd13fddf28bf053113be425aeec3b4d3cbcf3" "d25f7e97543fe8985d2bbe94db38a243003e424c" "1d046872501df967791e8a441d08acac445d5ba8" "e0e977756c45a4d8fe5271bb592bf0c47b9e9d81")
CROS_WORKON_TREE=("84bc6e187ff458f0c373e38281a0091cef17afb6" "b249be8f1b9899e830246b55fa042e8c0e5f80fa" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "b46e644aec0dd1cd749c20d1ff93b64d268bad90" "08b25b39a80d04b9911d3c8a4776da01b5c8bb12")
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
