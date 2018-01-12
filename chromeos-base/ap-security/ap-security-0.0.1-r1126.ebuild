# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("6e3bdb1dc3ccdc1883e65dbcb06af6951b9eadc3" "bb2187dee6c2d12f6f74cc133e7b671cff5a5847" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "f2973d3e055faf6e8624e80b3d4a12988fae53ba" "1f49e5af4e10493dc829de5c8d7bbb0d68a530ee")
CROS_WORKON_TREE=("66aee745bca7cb8c3c7750b6072f5da6b01b3ddc" "8af2d82e0353009ede60e5769551e45923fc4efa" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "3466a83092ab780ab06e883ecc14d56790ce9fd2" "fb02c95bbde7cb10d4ea39e4730a63513999e42c")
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
