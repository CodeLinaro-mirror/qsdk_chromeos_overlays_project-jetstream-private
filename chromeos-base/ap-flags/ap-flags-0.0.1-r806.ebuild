# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("1250df1e08dcc920b16f913e2a332fcb4ba057ce" "421deb63028af1380e55d84b587aa47fa2ff6da4" "494ef6ce12bb6ad19542044d0141477715935732" "460f60160ccf10c284167aa9016e9566e6a8a052")
CROS_WORKON_TREE=("4b7165e9569f7836acb9848c718af0aa657d0ea6" "0000a7c97f1f5175548650a3c5225b85c97c3c38" "443ebeba603cfc5154612a8334697ed2680a2f35" "668eb5794a75ce854227bb805cabc3048bf4b887")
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
