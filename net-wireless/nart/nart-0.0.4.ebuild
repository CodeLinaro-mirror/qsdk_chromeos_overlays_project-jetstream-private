# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

# Note: the source tarball was created this way:
# $ mkdir nart-0.0.4
# $ cp nart_src_v4.tar.gz nart-0.0.4/nart_src.tar.gz
# $ cp utf.bin nart-0.0.4/utf.bin
# $ tar zcf nart-0.0.4.tar.gz -C nart-0.0.4 .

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
