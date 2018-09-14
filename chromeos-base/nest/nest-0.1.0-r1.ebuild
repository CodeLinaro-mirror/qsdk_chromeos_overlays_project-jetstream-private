# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

inherit autotools toolchain-funcs

DESCRIPTION="Weave for chrome os"
HOMEPAGE=""
SRC_URI=""

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="*"
IUSE="ipv6 +dbus"

DEPEND="sys-apps/dbus
dev-libs/boost
dev-libs/icu"
RDEPEND="${DEPEND}"

src_unpack() {
	mkdir -p ${S}
	cp -r /nest/* ${S}
	cd ${S}
}

src_compile() {
	source build/scripts/environment/setup.sh
	make gale-development BuildJobs=1 BuildVerbose=1 || die
}

src_install() {
	mkdir ${D}/nest
	cp -vr results/gale/arm/gale/4.x.x/development/nest/* ${D}/nest
}
