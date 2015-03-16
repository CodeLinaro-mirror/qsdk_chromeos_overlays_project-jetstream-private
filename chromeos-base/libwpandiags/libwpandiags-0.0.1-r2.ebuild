# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=4

CROS_WORKON_COMMIT="8665b198664e77708eee9b60650dd02a63d09f76"
CROS_WORKON_TREE="32f4e1830b127bf81917a79bcf7eb7f985fedb5a"
CROS_WORKON_PROJECT="chromeos/vendor/silabs"
CROS_WORKON_LOCALNAME="../partner_private/silabs/"

inherit cros-workon

DESCRIPTION="Silabs library and ip-driver-app used by RF diags. The library has a command interpreter and app manages messaging between spi-server and host app via sockets."

LICENSE="Proprietary"
SLOT="0"
KEYWORDS="*"

src_unpack() {
	cros-workon_src_unpack
	S+="/libwpandiags/files/build"
}

src_install() {
	dolib.so libwpandiags.so
	dobin ip-driver-app
}
