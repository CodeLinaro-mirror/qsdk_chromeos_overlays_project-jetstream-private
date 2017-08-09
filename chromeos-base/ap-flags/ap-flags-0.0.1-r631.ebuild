# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("e3df1ad970516f15564839c4d0af80b5d66277d8" "2c95ae390334082b0dd1a862069cfb06638896c3" "dc69a611acb6f470ea42dec8e26ce6f9f817931f" "df096cd6e940e658844e9e7c526ef47447503658")
CROS_WORKON_TREE=("ff9040f1807c5b8502ac762a0a35e804d9526e0c" "27115ad1f5a97318f50e02a6ba24ec7ff904743d" "fa3867497bda1bf4b2927b9c76618788fb0428f4" "e0cad40f2ad649c8fe0674885448b7247efde4eb")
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
