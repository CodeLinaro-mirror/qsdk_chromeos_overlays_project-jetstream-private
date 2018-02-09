# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("21ece3ace803f98c50556c1f2d59d29cfbd0e15e" "b034ced4b135b1993e704249acb09ca713bdd247" "9ea291049f5fb531df272c0153f7ecd308c93dfd" "f9a3fe399012b6e682ba1d0be80db734cc48b328" "7403181a2e2581b0c7d5922a079bd8126fe2288d")
CROS_WORKON_TREE=("d72256d15bdcad8de8a2b4a28c3c461d74874ba7" "75f7d3c8d0061486fd3215d9d0d7a667d18f3ef8" "d0b4caf4930deb828bdae803740c794c0463629f" "bc75d5ee27bf2e450371304f30811f23bc77edee" "963d6f2d57d47c9548c0a93dc22d221f5df4f8ec")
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
