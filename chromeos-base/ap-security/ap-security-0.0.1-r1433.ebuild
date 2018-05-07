# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("faa42607949226759224bad25aca5196b2e428b2" "7bd8740ba1462472c6b0ff194a4d9e088f32ee6e" "4fe4b63b05545d529b900660c25381fce9fb6abe" "23bff100c99f95e0c2b36ea156f57fd3e664ba78" "2cf44c5546db43ebb9675b690b738ca3fde36614")
CROS_WORKON_TREE=("94a1336ddfc584b23df58564be093463f801d558" "cd5bf78687fb78ba3e7b3c591c8832645b9c387c" "2a49e1d61d74d5ade934a8afc01e7e64f99e7c1a" "a65a9aee1d1b98e687975fd2dcf1a8d7f2b47abd" "651e9ae00a48dbf4ab3306a825354c42ea02f6c5" "a6db1f6cf2e8502c3f02998c17f04b04b420fded")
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
