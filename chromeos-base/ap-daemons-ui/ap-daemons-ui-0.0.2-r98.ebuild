# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT="4daa5d900ea5d0317e23464257739dea7d67d3ad"
CROS_WORKON_TREE="0d1bac04b187b77878a098e047ed396ac6c9abb3"
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_PROJECT="chromeos/ap-daemons"
CROS_WORKON_LOCALNAME="platform/ap-daemons"

DESCRIPTION="WiFi Access point local user interface"

inherit cros-workon

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/ap-daemons
"

# Override portage defaults.
src_configure() { :; }
src_compile() { :; }

src_install() {
	dodir "/usr/www/cgi-bin"
	touch "${D}/usr/www/cgi-bin/disable_xsrf"
}
