# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=4

inherit udev osreleased crashid

DESCRIPTION="ChromeOS WiFi Access Point"

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="rebooter"

RDEPEND="
	app-arch/gzip
	app-shells/dash
	chromeos-base/ap-daemons
	chromeos-base/cryptohome
	chromeos-base/feedback
	chromeos-base/thermald
	dev-util/trace-cmd
	rebooter? ( chromeos-base/rebooter )
	net-dns/dnsmasq
	net-misc/bridge-utils
	net-misc/miniupnpd
	net-wireless/crda
	net-wireless/hostapd
	net-wireless/wireless-regdb
	sys-apps/ethtool
	!<chromeos-base/ap-daemons-0.0.3
"

S=${WORKDIR}

src_install() {
	dosbin "${FILESDIR}"/usr/sbin/*

	exeinto "$(get_udevdir)"
	doexe "${FILESDIR}"/udev/emit-upstart-event.sh

	udev_dorules "${FILESDIR}"/udev/rules.d/*

	dometricsproductid 3

	docrashid Jetstream
}
