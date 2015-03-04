# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=4

CROS_WORKON_COMMIT=("7d6c96221b3af0e06ce68549c3f7250ba9a6cc2c" "d398e3ed8ab81456f934146a4635e0e7cffa7d87")
CROS_WORKON_TREE=("7ace542f9d28c37217f69c8f2835ff64841778d6" "f0f4ae70af28b186bb6c23a20c0d03300d276b27")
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
	chromeos-base/chromeos-minijail
	chromeos-base/libchromeos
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

	dosbin "${OUT}/thermald_unittests" # TODO
}

src_test() {
	platform_test "run" "${OUT}/thermald_unittests"
}

pkg_preinst() {
	enewuser thermald
	enewgroup thermald
}
