# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ced4e754a5fb738f6aa284928656f1f2faa01309" "e5ee5bc15eae184a326f8c1eb1fd63ca1ae2d690" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "1e439fb572a59c6157f5766b7813c90411e23635" "e80e076d2a15fe0b1af437ab5093cb01966a4d72")
CROS_WORKON_TREE=("b74be2e05486c407c77d8118189d4bd207a1a6b5" "e10810f6c39219980b875acbb78802e36d96f44b" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "53915293f9375a7f168a5377a6dbfacf0bc6b992" "8eaeeb42bb76a02a6e3ee298b06c4b045bcfe746")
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
