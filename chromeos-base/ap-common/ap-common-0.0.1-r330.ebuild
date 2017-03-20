# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("6f2f9974fcf4d08964519f4280cc1dd671c30757" "289a00a7e96d42fd827326db8721e0218c32f927")
CROS_WORKON_TREE=("5dbdbe1eb0fbaa4f40b963377787c8144265bcf8" "6daa1757eb606ed36fb1d034a89330856c0bd6a7")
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
	chromeos-base/shill
	dev-cpp/gflags
	dev-libs/protobuf
	dev-libs/re2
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
