# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI="5"

DESCRIPTION="Atheros 3k firmware"
HOMEPAGE="http://www.qca.qualcomm.com/wp-content/uploads/2013/11/AR3012.pdf"

GIT_SHA1="df5e0a0f620b96dfd606ec7b26a5bdcb6789c0b5"
MY_P=${PN}-${GIT_SHA1}
SRC_URI="http://github.com/hhoffmanQCA/ar3k-firmware/archive/${GIT_SHA1}.tar.gz -> ${MY_P}.tar.gz"

LICENSE="LICENSE.qca_firmware"
SLOT="0"
KEYWORDS="*"
IUSE=""

S=${WORKDIR}/${PN}-${GIT_SHA1}

src_install() {
	insinto /lib/firmware/ar3k
	doins ar3k/AthrBT_0x01020201.dfu
	doins ar3k/ramps_0x01020201_26_le2p5dbm.dfu
	dosym ramps_0x01020201_26_le2p5dbm.dfu /lib/firmware/ar3k/ramps_0x01020201_26.dfu
}
