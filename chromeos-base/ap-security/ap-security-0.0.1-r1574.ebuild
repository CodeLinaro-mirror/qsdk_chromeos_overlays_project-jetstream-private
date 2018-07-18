# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("9327dc12559221e3d1c76305f90ceec7dbaca39e" "3e5363419d9d16a4e42bc894527bc89d06c7ad38" "5ea60c7133c6420e0e02e444deff87ab1c00c295" "4cbf619ae7389d6e4d53b082cc8e78b4b92cd2df" "5668aea6197697cedea2a43087e716259e7b13a5")
CROS_WORKON_TREE=("ce3911c93fc604a2c44c1878633891218a2c3f1b" "c47ce17035d4c2a68c232d10aaa4bd0e6456e2e9" "3fb6dcd9121397e6a6f1f446e96a4c8ebf531f7b" "ede9a812ba3421b9f852fad4e194d42f51b9f640" "72553d2af0c050da180ed055c837cced6b7875e2" "0ba5e34c1d38e9dc1b3cfe4f01acc96ed3c9e6c0")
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
# TODO(crbug.com/809389): Avoid directly including headers from other packages.
CROS_WORKON_SUBTREE=(
	"common-mk buffet"
	""
	""
	""
	""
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
