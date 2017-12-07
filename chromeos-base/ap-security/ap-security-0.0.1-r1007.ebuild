# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("f41c2a48468003cc129fd9ec21ceed977de7fe25" "3373620793ee7cf095203beab255a6266dec2f8e" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "605d9658a6e56e19d2d7f13057a14aa713f8c610" "d1421ddabfd8b0f0452b610b53eb2ac54ca24f6c")
CROS_WORKON_TREE=("5f82be5bd009fa16183279abb7798957079eed34" "6fcb25abb6bc5a06dad6bfb73d6af41f01b08e05" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "9d280ca5d31ac934ec010ec78cd49d9d32fecc05" "19a53ed87249db9e6e2e17cd855619634acc4fe4")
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
	chromeos-base/webserver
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
