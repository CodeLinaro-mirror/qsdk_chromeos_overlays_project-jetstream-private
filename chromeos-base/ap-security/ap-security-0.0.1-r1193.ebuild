# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("0faa239db8e7eb93874914a80d3c7d0d839c9aa2" "9640f73e2ab2e838adda1d8c860bf23f57ee0ed9" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "eab927350c2b1a4fae24d3814c1dfa7bb5bd8eb1" "6b8950450812d1b6d27b73779c209a19bb61e89f")
CROS_WORKON_TREE=("e14cca2bb9d618a66eea8bb0d7aa8b1a25e5fe99" "b78b312522310f6dcf4684fc78e0f77198303a86" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "e5c9814a2c1d84f60215e212066d929496b66001" "4d0a1a70005bfc44c7fdf6e734a93ce7ae30e39b")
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
