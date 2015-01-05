# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT="0f3d4e09555ba4016133d927162821da7cc1e550"
CROS_WORKON_TREE="02c2097eaae775e3e061b1358ac8833181b929d9"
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
