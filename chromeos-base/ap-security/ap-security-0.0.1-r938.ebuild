# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("197cf3e9b38a0c4e3813e4232671dc850fd0da50" "b3a2ce12467c16bc88262a99d22844500fdb8c9e" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "5235b89f0214a5aa832b8b0406cf9f55cf3b0dfb" "4355f43db3c368c90b338be10ed6eceb4f35df6f")
CROS_WORKON_TREE=("ba32a0fe5c99e598a12c2f1f6eb4ee9712a709e7" "bfc701e888c1cc6a299ea8acb9481dfb260973af" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "9f9fad27c6f547881e31f84fb1212ac378e58aaa" "9baa6e998bebcb08c46e8dc642abc0c4cc8e4031")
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
