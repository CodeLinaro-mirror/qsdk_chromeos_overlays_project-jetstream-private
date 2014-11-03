# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=4

inherit udev osreleased

DESCRIPTION="ChromeOS WiFi Access Point"

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="rebooter ap-init-ng"

RDEPEND="
	app-arch/gzip
	chromeos-base/ap-daemons
	chromeos-base/feedback
	rebooter? ( chromeos-base/rebooter )
	net-dialup/ppp
	net-dns/dnsmasq
	net-misc/bridge-utils
	net-misc/dhcp
	net-misc/dhcpcd
	net-misc/miniupnpd
	net-wireless/crda
	net-wireless/hostapd
	net-wireless/wireless-regdb
	sys-apps/ethtool
	www-servers/lighttpd
"

S=${WORKDIR}

src_install() {
	dosym /var/lib/resolv.conf /etc/resolv.conf
	dosym /var/lib/resolv.conf /etc/ppp/resolv.conf
	dosym /var/lib/ppp-secrets /etc/ppp/pap-secrets
	dosym /var/lib/ppp-secrets /etc/ppp/chap-secrets

	insinto /etc
	doins -r "${FILESDIR}"/etc/*
	fperms 600 /etc/sudoers.d/90_www

	dosbin "${FILESDIR}"/usr/sbin/*

	insinto /etc/init
	if use ap-init-ng; then
		doins "${FILESDIR}"/init-ng/*
	else
		doins "${FILESDIR}"/init/*
	fi

	exeinto "$(get_udevdir)"
	doexe "${FILESDIR}"/udev/net.*

	udev_dorules "${FILESDIR}"/udev/rules.d/*

	dometricsproductid 3
}
