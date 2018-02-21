# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("5dbceea5e91932e855404807d551d73894580735" "4b9ddb9e0a7e88b9dcf975486aa1abd9817deb10" "9d9dd78dea7b0a62689baf2859e133320bcfcd1f" "9c83787162ef9d7b707f1a6bf652506534f5ac1b" "a59bd7b13072997cfee530c4712874290a4a22e7")
CROS_WORKON_TREE=("0164e13d38c3f1dc79e8ee4124a6100a0b046d41" "d2fab7afc7f05e5f954ed9f3138bb2c3c7699d60" "22f4795e7daa0fb6038bbd946fac4c7da0fd5b77" "bcda22978ff83057c994778e4b369b388f2fecfd" "619c80c37affa338bb73ecd9e88d1124020e59d8")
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
