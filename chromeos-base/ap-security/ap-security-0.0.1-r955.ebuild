# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("619471e97b6197290448c268f9d51974a9ac193f" "8249c889ca7f590390e1d16d9ca3777807f357ef" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "42b202e71b5e735e4a74ab5eec1b261e1de69a2a" "c5644afd9fb1d32d7cd1504e8b4b7867a8e8fd28")
CROS_WORKON_TREE=("ebe3c4d39d139164bdbf4bf8b559d74bc32d391b" "a80c611f6e180ab041c90cf10739cb5995b7a6cb" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "1551e770985735bd9ff7b4849f8f8f621b543704" "d79dbe0fdaa51a99b283069add3033c6967ffc5e")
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
