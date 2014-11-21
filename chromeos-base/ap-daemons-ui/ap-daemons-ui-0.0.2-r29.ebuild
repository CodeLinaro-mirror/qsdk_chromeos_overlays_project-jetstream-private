# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT="1bd2db8de4c255eb66949cd3d653e57f31e327e4"
CROS_WORKON_TREE="9962d07bc0bdf3f75d5e56584f05bf0fb5819bc5"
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
