# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("7c81048c7fcc85467838fbdd896eb5c60b04cde0" "9640f73e2ab2e838adda1d8c860bf23f57ee0ed9" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "eab927350c2b1a4fae24d3814c1dfa7bb5bd8eb1" "84b94bbe134910c5f941a005fa93efb988f8f345")
CROS_WORKON_TREE=("ca40e4c9d046da23698c38c6a9be7b50e68d8c70" "b78b312522310f6dcf4684fc78e0f77198303a86" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "e5c9814a2c1d84f60215e212066d929496b66001" "6bf99343ce1ef07ca9bba8b8377a1a1347bfa4b7")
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
