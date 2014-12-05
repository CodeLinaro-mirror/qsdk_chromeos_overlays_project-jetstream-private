# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI="5"

inherit eutils toolchain-funcs

DESCRIPTION="QCA NART tool (only for factory/test images)"

if [[ ${PV} = 9999 ]] ; then
	SRC_URI=""
else
	SRC_URI="gs://chromeos-localmirror-private/distfiles/${P}.tar.gz"
fi

LICENSE="Proprietary"
SLOT="0"
KEYWORDS="*"
IUSE=""

RDEPEND="dev-libs/libnl:3"
DEPEND="${RDEPEND}"
RESTRICT="mirror"

S=${WORKDIR}/${PN}

src_unpack() {
	if [[ ${PV} == 9999 ]] ; then
		cp -rp "${FILESDIR}/${PN}" "${PN}" || die
		cp -p "${FILESDIR}/utf.bin" . || die
	else
		unpack ${A}
		unpack ./nart_src.tar.gz
	fi
}

src_prepare() {
	epatch "${FILESDIR}/${P}-fix-build.patch"
	epatch "${FILESDIR}/${P}-fix-write-to-vpd.patch"
	epatch "${FILESDIR}/${P}-fix-interface-names.patch"
	epatch "${FILESDIR}/${P}-fix-read-from-vpd.patch"
}

src_configure() {
	tc-export CC PKG_CONFIG
}

src_compile() {
 	emake -f makefile.nart all \
		AKRONITE=1 GDB=1 ART_ROOT="${S}" WORKAREA="${S}"
}

src_install() {
	dosbin nartbuild/nart.out
	dolib nartbuild/*.so
	insinto /lib/firmware/ath10k/QCA988X/hw2.0
	doins ../utf.bin
	dosbin BoardData/*.bin
}
