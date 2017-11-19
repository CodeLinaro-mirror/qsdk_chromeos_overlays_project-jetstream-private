# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("8ea7eb087fd43e895dd75fe68b7edf52da769001" "b3a2ce12467c16bc88262a99d22844500fdb8c9e" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "8966ff7daaad0a73e62a4b52da873d7e5089b7c0" "62d40f23cf99f411ac5566cb3321d8def2e80f7c")
CROS_WORKON_TREE=("c3056353b9ac2e11252ba87bf3e42a87c7feef2c" "bfc701e888c1cc6a299ea8acb9481dfb260973af" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "99ca676fb19c59ec285e1fe95b3627c0752a521e" "a87b29e54b82abd68c8834174908ad24b701c699")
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
