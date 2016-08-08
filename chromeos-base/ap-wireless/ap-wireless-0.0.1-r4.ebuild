# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ecfe48055571b825d83f15cd7df04f58de0b2bd7" "48728d6d5c5be1f7b399b2c2be8d17e79dae2b40")
CROS_WORKON_TREE=("1f36ced34122f53774375fcbf4e842beffa00568" "4b825dc642cb6eb9a060e54bf8d69288fbee4904")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap/wireless"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap/wireless"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap/wireless"
)

PLATFORM_SUBDIR="wireless"

DESCRIPTION="Jetstream wireless radio configuration and monitoring daemons"

inherit cros-workon generate-upstart-conditions platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/libbrillo
	dev-cpp/gflags
	"

DEPEND="
	${RDEPEND}
	dev-cpp/gtest
	"

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/ap/wireless"
}

src_install() {
	insinto /etc/
	doins -r "${S}"/etc/*

	generate_upstart_conditions "${D}/etc/init/*"
	dosbin "${OUT}"/ap-wireless-optimizer
}

src_test() {
	platform_test "run" "${OUT}/ap-wireless_unittest"
}

pkg_preinst() {
	enewuser ap-wireless-optimizer
	enewgroup ap-wireless-optimizer
}
