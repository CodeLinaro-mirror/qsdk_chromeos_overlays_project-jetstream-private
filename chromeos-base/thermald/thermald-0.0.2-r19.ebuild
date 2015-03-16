# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=4

CROS_WORKON_COMMIT=("19c5b009cd7031dd487aa381d27f37f7988abfce" "53b99c8e8428fe7baabc9f9f82f401861f307ae5")
CROS_WORKON_TREE=("fd1b589c85e956d60325702dbcbf7840091db165" "bc0560e7ec9785229cb8828e762d012ef92de62a")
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
