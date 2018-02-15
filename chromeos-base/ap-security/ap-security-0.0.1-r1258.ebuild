# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("72548bc1124e991ab9d79c968764e18db13ab9db" "54b794394ef97edaed9ea523ba054bd90782e439" "9d9dd78dea7b0a62689baf2859e133320bcfcd1f" "9c83787162ef9d7b707f1a6bf652506534f5ac1b" "fa4c4424aa38e10cbb9049fdd094f5b49cf00b18")
CROS_WORKON_TREE=("6d22c2758f5d2e289f371f8593674127d76bd01c" "d98ca91bdba804016494ad9d87af85ad42c42c03" "22f4795e7daa0fb6038bbd946fac4c7da0fd5b77" "bcda22978ff83057c994778e4b369b388f2fecfd" "eb84ab22b0a529cb9bff785c5ddd55084e4641ae")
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
