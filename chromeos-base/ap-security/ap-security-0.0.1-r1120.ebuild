# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("3e64fba0b9fb23f53d24df7ce40fce5ab06a35f5" "b1e8a9d76c7b78ef810db3803a622c1b16fd2a95" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "f2973d3e055faf6e8624e80b3d4a12988fae53ba" "670126a8ae970ab3ae6b2521988906629bfce94a")
CROS_WORKON_TREE=("e7aed09b9d5f26d5013358dcd0fffbd34d165d25" "036282f3deb8bf7a9243cc3dce2456b0f8df19df" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "3466a83092ab780ab06e883ecc14d56790ce9fd2" "f69433ba26938522360be1e1ae5fba4dc0639b3d")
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
