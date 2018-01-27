# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("1fc6fc42c9dc00d28359a7fa8aee8261e7e2bd03" "b065f69ca8b1307d4d469fb5c1709bd063366664" "9ea291049f5fb531df272c0153f7ecd308c93dfd" "ac2f0f206a14b9e528d09e80f867bf3c0a8d55d7" "2db4026e23a8b09e8afe6fbb9a130729c8b5160d")
CROS_WORKON_TREE=("c70c9803500de84ad2ae989eddcc7f23dde481ef" "25065e0d16cf4565b37e6cc2b7c6d22d52173037" "d0b4caf4930deb828bdae803740c794c0463629f" "fcbcdf1208dea098af99db2ce6605000fca623b8" "62d60e8346bbc0852670a6786d927964b5f31453")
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
