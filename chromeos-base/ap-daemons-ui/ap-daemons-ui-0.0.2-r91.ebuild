# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT="b52622d73c45bb068a51fbf5889c5b31b43670cd"
CROS_WORKON_TREE="5aba8bb2b0674e80d9070567780821fce1e5314a"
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
