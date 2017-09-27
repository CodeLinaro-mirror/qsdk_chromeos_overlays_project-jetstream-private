# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("7d4b7729e3bf5eebd140f663ba4a0ce02170296b" "e5132672d5cf1c3a9e2798fde03385dec96551d3" "d25f7e97543fe8985d2bbe94db38a243003e424c" "cf6f1b130154ab3e19c671f90564167236c79c30" "9ad9dc3f88ff9da05fc29d3cbfeeb25270af5950")
CROS_WORKON_TREE=("0106d2ab200c01285266dc2e2759a9a16010d4c9" "cbe0f9c3d34ac578180ce600151eadeb5292194f" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "9be686ac70e08b47f40b53491ab0fafd7e3d05a3" "7996dd3233612e273248d40d05609e0f050063b3")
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
