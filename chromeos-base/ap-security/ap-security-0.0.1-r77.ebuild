# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("2dff3ce1c9f7ab5ca7e96ccdeaf07c038c3a53e2" "e5b00162615486c7e99f097f02fb8a1481a2e80b")
CROS_WORKON_TREE=("ec02a641bee6af653bf1d9d7283830df8ba2298f" "294d35e0999351920fb3981933f0953e45303077")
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
	dosbin "${OUT}"/ap-arp-spoofing-detector

	insinto /etc/
	doins -r "${S}"/etc/*
}

src_test() {
	platform_test "run" "${OUT}/ap-security_unittest"
}

pkg_preinst() {
	enewuser ap-arp-spoofing-detector
	enewgroup ap-arp-spoofing-detector
}