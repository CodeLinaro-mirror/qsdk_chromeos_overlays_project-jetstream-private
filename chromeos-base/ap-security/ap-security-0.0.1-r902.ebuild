# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("412b20e484d7086574da219e51897d9252dd2b6a" "bc2dac3ae9b841020bf68037e33df78c291d81f7" "d25f7e97543fe8985d2bbe94db38a243003e424c" "4e7f9cf6b0bc77150e78f03eeacbca8431d46afe" "d8d7365072755f5726fbf1f4677efe3129a264a7")
CROS_WORKON_TREE=("a90905046fb3e3fc3d112550dc2ec9c742458756" "fd56124c6767e158a1f8592e1b5ae60f8f26d6f8" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "769515efcb2575fad75805177c6e9da2bae2c0b8" "5cc7a746c8ee7f3cd2d1750a0c96023279664e8c")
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
