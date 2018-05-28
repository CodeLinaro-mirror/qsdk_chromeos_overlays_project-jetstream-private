# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("a620205f1a6ab4da221f0af3adae2a41f9eaf314" "31ffd81963ac05b028d8351c8d2596e9fecf874f")
CROS_WORKON_TREE=("f5405d92a8a8b7e8be684f0e3bb399a5383d55c4" "01890d034bbb2e114b8e6fecb4cfc36e650fcd1f")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap"
)
CROS_WORKON_DESTDIR=(
	"${S}/${CROS_WORKON_LOCALNAME[0]}"
	"${S}/${CROS_WORKON_LOCALNAME[1]}"
)

PLATFORM_SUBDIR="flags"
DESCRIPTION="Jetstream Runtime Flags daemon"

inherit cros-workon platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/buffet
	chromeos-base/libbrillo
	chromeos-base/libchrome
	"

DEPEND="
	${RDEPEND}
	"

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/ap/flags"
}

src_install() {
	insinto /etc/
	doins -r "${S}"/etc/*

	dosbin ${OUT}/ap-flags
}

pkg_preinst() {
	enewuser ap-flags
	enewgroup ap-flags
}
