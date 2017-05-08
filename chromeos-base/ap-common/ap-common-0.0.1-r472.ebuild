# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("4843d6b13cf0d5e8de79964f881ce70ceab8aaec" "663d650455811f58794c0c5f7650368fc435f4ef" "d873284b3b8ea81ca97cae7f9178434df73042e9")
CROS_WORKON_TREE=("f1c7e0a66b9da8a2fcbe34f480a29af193c68a04" "150e4b2c4a8b8c8c38f6db8678c0fd5385e7d1b6" "583cee5263fd7427b23c6f00b1a9a29a6cf87c7b")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap"
	"platform/ap-daemons"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap"
	"chromeos/ap-daemons"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap"
	"${S}/platform/ap-daemons"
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

	dolib "${OUT}/platform/ap/common/libdevice-configuration.a"
	dolib "${OUT}/platform/ap/common/device-configuration."*o
	dolib "${OUT}/platform/ap/common/libinterface_names.a"
	dolib "${OUT}/platform/ap/common/interface_names."*o
	dolib "${OUT}/platform/ap/common/libip-address.a"
	dolib "${OUT}/platform/ap/common/ip-address."*o
	dolib "${OUT}/platform/ap/common/libmonitorplugin.a"
	dolib "${OUT}/platform/ap/common/libmonitorplugin."*o
	dolib "${OUT}/platform/ap/common/libshill-common-client.a"
	dolib "${OUT}/platform/ap/common/libshill-common-client."*o

	dolib "${OUT}/platform/ap/common/libstorage_proto.a"
	dolib "${OUT}/platform/ap/common/libruntime_state_proto.a"
	dolib "${OUT}/platform/ap/common/libstats_proto.a"
	insinto /usr/lib/gen/ap/common
	doins "${OUT}/platform/ap/common/gen/ap/common/runtime_state_proto."*o
	doins "${OUT}/platform/ap/common/gen/ap/common/storage_proto."*o
	doins "${OUT}/platform/ap/common/gen/ap/common/stats_proto."*o

	insinto /usr/include/ap/common
	doins "${OUT}/gen/ap/common/"*.pb.h
}

src_test() {
	platform_test "run" "${OUT}/ap-common_unittest"
}
