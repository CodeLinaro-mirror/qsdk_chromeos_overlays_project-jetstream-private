# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("d4003fd4cfcd1e05e9a55dc82ba9b327a0c44f8b" "9cd1f23a000dd36b1b285e7b9f8e7c1f242fa653" "9d9dd78dea7b0a62689baf2859e133320bcfcd1f" "bc8f368296f6196b5fd53e32f3353bfa88258062" "8822ca564170559da4f7510b4247fee4119d05bd")
CROS_WORKON_TREE=("54d1c5bc95f8115bdb3d9d298fc410d785e2080b" "09bb273864206c98ce932278ac9c4d394dbc223e" "22f4795e7daa0fb6038bbd946fac4c7da0fd5b77" "a90e8e3c84894c9c252ffd9ff7f5c637f2f36135" "479a2322c02e950d308cb47d626f52a562867e6f")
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
