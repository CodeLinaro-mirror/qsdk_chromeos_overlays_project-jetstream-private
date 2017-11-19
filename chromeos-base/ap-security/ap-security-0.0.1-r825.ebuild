# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("eb26f539cb07a9eb0f569fa652273c7a09b33fc7" "55dba6d59ca2b9749d9dc6f9a20d153a2a2d3897" "d25f7e97543fe8985d2bbe94db38a243003e424c" "59dfb8d9a18a58d0e0f0f7b52e48165206764ae5" "c4536660723300d35fe68c80cafdc1f8664f5f78")
CROS_WORKON_TREE=("f8ff64bb5a37cf62182ac5c39da04f3fb5291ad2" "bf93baa83ea6be3ffcbc725b5e76d443d992edbf" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "f3bd4bf297d2c51809bfda63320e51907ec96b8b" "dca40ff0dde2b41fd29aabd5c30910e79cc481ff")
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
