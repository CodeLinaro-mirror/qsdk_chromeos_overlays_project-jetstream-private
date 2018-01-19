# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("e4e94957787a54e9766aea65ba73c9b8b4ec3900" "6d101fc951b98eaa7057687385a94be5a9c5ea24" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "3763ef410a093d30e1ffa07e67a15948aba7bbda" "42a342b9b9bd2984d701d091c9774a956e6988ea")
CROS_WORKON_TREE=("01697a35e1c1c3c3ae606b41680418f090f38974" "0a1db4e35d70b2ddb91b7bc1ab0b5deeea90266a" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "d1e71f739c1ac9e24d8329c7006f803f1ed18a32" "6c37cb6b0c91d1f507f8459ae1216f5ce6805677")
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
