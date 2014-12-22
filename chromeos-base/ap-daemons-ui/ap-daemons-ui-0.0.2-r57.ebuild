# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT="c7838ed659bb6e3b61c5bf8db6fa71955a2f6824"
CROS_WORKON_TREE="d8632852a3a961faeb19c5156f1de2d084fdf115"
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
	insinto /usr/www
	doins "${S}"/www/*.html

	insinto /usr/www/css
	doins "${S}"/www/css/*

	insinto /usr/www/images
	doins "${S}"/www/images/*

	insinto /usr/www/js
	doins "${S}"/www/js/*.js
	doins "${S}"/www/js/*.map

	dodir "/usr/www/cgi-bin"
	touch "${D}/usr/www/cgi-bin/disable_xsrf"
}
