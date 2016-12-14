# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("fa8918fed45a767c5140905ca2e0b64fe8bf7778" "e10a9867b79bffdef93fc544f9db4b7a43a2a8e7")
CROS_WORKON_TREE=("76bc59dbda7ef2c365090a3b0ee143b0996f16b8" "1f8a1f9ac2a3906ec923fc4b46c89cd76a1541c0")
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