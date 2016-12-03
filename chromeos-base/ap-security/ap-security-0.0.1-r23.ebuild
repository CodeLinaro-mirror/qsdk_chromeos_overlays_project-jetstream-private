# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("e9ba376f431389bb814fe9ecdb69640b4eec2968" "868b7c609185f5dc35296b26c1699eb169b78cf0")
CROS_WORKON_TREE=("c8c98947566af74f898fc2c46d299f0bc7ab2e91" "ec6a884a299500704e86a9c163a0aa6e047c9d38")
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