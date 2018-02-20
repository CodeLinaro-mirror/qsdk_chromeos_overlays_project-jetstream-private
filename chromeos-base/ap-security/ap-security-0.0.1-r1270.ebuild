# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("1239c238f0f6ddb98d78474af48e3a600f2a8f5f" "6879197daccdb26f61b5eae7a5de6f78f5b12e4a" "9d9dd78dea7b0a62689baf2859e133320bcfcd1f" "9c83787162ef9d7b707f1a6bf652506534f5ac1b" "0f6f62d76c2ade0bcf4e0ef6f2e803d05aa9373f")
CROS_WORKON_TREE=("41a6174e6e371f850b2ad8f34fbf497aa65e61cd" "d4b7f0f6a31d6b03c04be90491479d64e81e20e1" "22f4795e7daa0fb6038bbd946fac4c7da0fd5b77" "bcda22978ff83057c994778e4b369b388f2fecfd" "68c455011dd4dda455d824bec1f1cb49cae05e20")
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
