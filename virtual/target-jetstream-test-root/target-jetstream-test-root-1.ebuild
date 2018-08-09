# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI="4"

inherit udev

DESCRIPTION="Jetstream-specific packages for the root of a test image"
HOMEPAGE="http://dev.chromium.org/"

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="wifi_testbed_ap"

RDEPEND="
	app-admin/sysstat
	!wifi_testbed_ap? ( chromeos-base/ap-daemons )
	chromeos-base/nlcli
	chromeos-base/spi-server
	net-dns/bind-tools
	"

S="${WORKDIR}"

src_install() {
	# Install factory specific inhibit-* upstart jobs
	insinto /etc/init
	doins "${FILESDIR}"/factory/etc/init/*

	# Install upstart jobs used in test build.
	insinto /etc/init
	doins "${FILESDIR}"/test/etc/init/*
	dosym  /usr/local/lib/sa/sadc /usr/local/bin/sadc

        # Install udev and dhclient tools to manage USB test interfaces.
	udev_dorules "${FILESDIR}"/test/lib/udev/rules.d/*
	exeinto "$(get_udevdir)"
	doexe "${FILESDIR}"/test/lib/udev/*
	insinto /etc
	doins "${FILESDIR}"/test/etc/dhclient_usb_test_interface.conf

	# gale-test-interfaces: relies on shell constants from packages not
	#   used on testbed images (ap-daemons)
	# usb-test-interfaces: overrides shill behavior for USB ethernet for
	#   jestream-specific reasons
	if use wifi_testbed_ap; then
		local i
		for i in \
			configure_gale_test_interface.sh \
			configure_usb_test_interface.sh \
			rules.d/05-gale-test-interfaces.rules \
			rules.d/10-network-usb-test-interfaces.rules
		do
			rm "${D}/$(get_udevdir)/${i}" || die
		done
	fi
}
