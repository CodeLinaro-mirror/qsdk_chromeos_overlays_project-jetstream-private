# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("74ea0af8082273780e3dd445eb76965fb2337522" "d43b56b1042ba977f9e92141e80966dcb6bffa68")
CROS_WORKON_TREE=("57499e53b790d5f5d2047cb04a459f17d3bf9774" "31c9f159f1e71ff3bd5e5f5259f28aab56f23972")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=("platform2" "platform/ap/security")
CROS_WORKON_PROJECT=("chromiumos/platform2" "chromeos/ap/security")
CROS_WORKON_DESTDIR=("${S}/platform2" "${S}/platform/ap/security")

PLATFORM_SUBDIR="security"

DESCRIPTION="Jetstream security daemons and scripts."

inherit cros-workon platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/ap-common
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
