# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("b9e225a2baddbbc8f398adc94c2fb142832d384e" "9b8377f95177679d7bd1ddd92dcefff94f8a13b1")
CROS_WORKON_TREE=("40c1a0682fffc52625f0cb27c70c12d6fb1c1d0c" "d7f6a823b0abe74ffb0ca249007d300e7e4d6c2f")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap"
)

PLATFORM_SUBDIR="common"
DESCRIPTION="Jetstream Common Code"

inherit cros-workon platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/buffet
	chromeos-base/libbrillo
	chromeos-base/metrics
	dev-cpp/gflags
	dev-libs/protobuf
	"

DEPEND="
	${RDEPEND}
	dev-cpp/gtest
	"

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/ap/common"
}

src_install() {
	dolib "${OUT}/platform/ap/common/libapcommon.a"
	# TODO(nathanbullock): Fix so we don't need these .o files.
	dolib "${OUT}/platform/ap/common/libapcommon."*.o

	insinto /usr/include/ap/common
	doins *.h
}

src_test() {
	platform_test "run" "${OUT}/ap-common_unittest"
}
