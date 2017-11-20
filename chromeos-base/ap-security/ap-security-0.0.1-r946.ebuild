# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("98b60d3cfbce328829fd58623a339de5a41ac9ac" "b3a2ce12467c16bc88262a99d22844500fdb8c9e" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "8966ff7daaad0a73e62a4b52da873d7e5089b7c0" "2a974e4bb6210547918098e4e30e347e0ede232e")
CROS_WORKON_TREE=("c09cac8ff9aaa7f6db3fa9989e4e85041bed5b95" "bfc701e888c1cc6a299ea8acb9481dfb260973af" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "99ca676fb19c59ec285e1fe95b3627c0752a521e" "86cf15376655a42cc28ecf11f51af2a40d505079")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap"
	"platform/ap/security"
	"platform/ap/wireless"
	"platform/ap-daemons"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap"
	"chromeos/ap/security"
	"chromeos/ap/wireless"
	"chromeos/ap-daemons"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap"
	"${S}/platform/ap/security"
	"${S}/platform/ap/wireless"
	"${S}/platform/ap-daemons"
)

PLATFORM_SUBDIR="security"

DESCRIPTION="Jetstream security daemons and scripts."

inherit cros-workon platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/libbrillo
	chromeos-base/libchrome
	chromeos-base/metrics
	chromeos-base/shill
	dev-libs/re2
	sys-apps/dbus
	"

DEPEND="${RDEPEND}"

src_compile() {
	platform_src_compile
}

src_unpack() {
	local root="${S}"
	platform_src_unpack
	S="${root}/platform/ap/security"
}

src_install() {
	insinto /etc/
	doins -r "${S}"/etc/*
}

src_test() {
	platform_test "run" "${OUT}/ap-security_unittest"
}
