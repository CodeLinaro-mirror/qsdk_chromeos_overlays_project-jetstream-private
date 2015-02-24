# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=4

CROS_WORKON_COMMIT="e6eb00803e98c0978f91897eaab475bd53d0a3bd"
CROS_WORKON_TREE="3bf7e793129d023b406629d6b774ac166166b8c1"
CROS_WORKON_PROJECT="chromeos/third_party/wpan-tools"
CROS_WORKON_LOCALNAME="../third_party/wpan-tools/"

inherit toolchain-funcs cros-workon

DESCRIPTION="Nest Labs 15.4 RF diags command line interface"

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"

DEPEND="chromeos-base/libwpandiags"
RDEPEND=${DEPEND}

src_unpack() {
	cros-workon_src_unpack
	S+="/wpan-diags/files"
}

src_compile() {
	tc-export CC CXX
	emake
}

src_install() {
	dobin nlcli
}
