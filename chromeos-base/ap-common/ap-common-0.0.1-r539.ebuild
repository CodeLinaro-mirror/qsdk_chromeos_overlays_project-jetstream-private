# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ec0ce0be8b8ba6a82f6a7f06cb21dc91bd372411" "30010a18bf076d672b25a86b189873b1960878b0" "b4ef9c678d01067df82d982a901463040680b370")
CROS_WORKON_TREE=("b352b0feb08f530ed0b41eea86b538148696fff0" "0602354e7c7383b16b0c66cd501a31f609f7ae74" "1b5b9896ac3eaca2953ed18c768f05561d6aabeb")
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
