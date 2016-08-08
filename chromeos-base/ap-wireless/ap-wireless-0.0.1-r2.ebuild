# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("5d272775204bcb45c15a0f5842e4dd26dd6b236c" "48728d6d5c5be1f7b399b2c2be8d17e79dae2b40")
CROS_WORKON_TREE=("5014fc22493ecadb28f9fdd4352ec214b90541bc" "4b825dc642cb6eb9a060e54bf8d69288fbee4904")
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

inherit cros-workon platform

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

src_test() {
	platform_test "run" "${OUT}/ap-wireless_unittest"
}
