# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=4

CROS_WORKON_COMMIT=("37d388d9d0f3c91ab8a2fc637cdba96a7d86834c" "01767a56124faad3079a3700b6784330709842e5")
CROS_WORKON_TREE=("d2f6a3aa3a2a5bb35db9020b9cab0cf3e0fc7dd9" "c1b959c4662eec16e8b5c6a382e786a31765b012")
CROS_WORKON_INCREMENTAL_BUILD=1

CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/thermald"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/thermald"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/thermald"
)

PLATFORM_SUBDIR="thermald"

inherit cros-workon platform udev user

DESCRIPTION="Thermal daemon"

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/libbrillo
	chromeos-base/metrics
	chromeos-base/minijail
	"

DEPEND="
	${RDEPEND}
	test? (
		dev-cpp/gmock
		dev-cpp/gtest
	)
	"

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/thermald"
}

src_install() {
	dosbin "${OUT}/thermald"

	insinto /etc/init
	doins "init/thermald.conf"

	udev_dorules "udev/99-thermald.rules"
}

platform_pkg_test() {
	platform_test "run" "${OUT}/thermald_unittests"
}

pkg_preinst() {
	enewuser thermald
	enewgroup thermald
}
