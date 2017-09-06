# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("b4345dfce8d559d7667f3dd7feaffc72788b419a" "55706b29b2b2a57cc6cf05f63c37d501c08a8461" "72cbd38a12c33112ad7a2a81111eae89ef5d6afb" "a78bd509e7e19fb663b189799534ac6c89672026")
CROS_WORKON_TREE=("83b088ba182c68587c9bfd9b7e4bb9915f8d6b9a" "b18cc40deb15101df7b9b51881b413de0d698fec" "72f2cd6628e0030bb8228f10576276c4fe028184" "be410b2e76a2193f1b1f1bd9d671c9987df7b0b1")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap"
	"platform/ap/wireless"
	"platform/ap-daemons"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap"
	"chromeos/ap/wireless"
	"chromeos/ap-daemons"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap"
	"${S}/platform/ap/wireless"
	"${S}/platform/ap-daemons"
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
	chromeos-base/shill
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
