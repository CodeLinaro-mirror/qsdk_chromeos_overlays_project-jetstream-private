# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ca495c6af9dbf80d16b1802564b1f40fc5d4ed6d" "1bce573c31679076c55beab65c535ce3fb9cd344" "dc69a611acb6f470ea42dec8e26ce6f9f817931f" "8526c8c6d683851c22263d3d0e1ed9427d3b3b12")
CROS_WORKON_TREE=("862d943691606267385f3be4aa7ae0c36afdc4e4" "1c41eb2e3aa3c71674dc4cda6193c51e3eb717ad" "fa3867497bda1bf4b2927b9c76618788fb0428f4" "e7c92f5488f9d87239c20a8474494ea6469c4574")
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
