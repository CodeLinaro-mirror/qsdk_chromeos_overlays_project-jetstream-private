# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("9efd25fa74bc1ceb64e0bb3ad679baa579d12fac" "6ac55f28f8cc3e96abecbe805887895965cdf5f8" "d25f7e97543fe8985d2bbe94db38a243003e424c" "517b65f8110f922b6ab7aa6a8ecad71aa382aaa8" "0bbd692f1ca696cc21b89f23093ebfb5ad82f5d6")
CROS_WORKON_TREE=("43ac5fc211544d9cfad8de8c0c0f80279a5ad77d" "fa863b7d2d857f8b682bed6e1caa0cc72dd97c95" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "1f90f4ffdda54ac2851c7e3962d0a25a61cfa480" "9ce54c4fb11e895188269ce347b8e1376d2f97d2")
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
