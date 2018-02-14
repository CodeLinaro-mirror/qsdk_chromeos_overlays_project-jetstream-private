# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("2b7ad81aaeb78d76f8b70376854d21de04439648" "c1c7a07984e05c6a460e086f4f797a4d51ac83e9" "9d9dd78dea7b0a62689baf2859e133320bcfcd1f" "af26309440cd83d2ea14cac60ece0a19dc52cf1b" "d26f7cee50ec29a93768f177c9666fffef809d4e")
CROS_WORKON_TREE=("874a68cb6f45d5f740578cee5b7ae94bc7a28821" "c18514874e13dbbe043a5eabd559b981e93d595a" "22f4795e7daa0fb6038bbd946fac4c7da0fd5b77" "b2097eaaa430a80c04d30e49dfdc57dec3dde5ce" "f3f8f5e98215f1a8f0ac315e439c112578ae4f87")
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
