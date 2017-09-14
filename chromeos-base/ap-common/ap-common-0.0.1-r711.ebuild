# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("18d9b4cdb7cb8059b29260893e4be9cf5cf6ec2e" "7fe65f6bd43d14711b5e78cdfee6dffe51ead475" "9ad40806f3916eeef1dd19dade43b76c4b2d38d7" "1a0f322740c56be9ddaf1391d05afd03ffed4d00")
CROS_WORKON_TREE=("10c54f3baf29234bdc0087004bbba0de29266d00" "b6461597ead285769f91038deafc78039d628332" "d6b7610a51d3710983c981ae59d23695f177eb54" "9ece56f8c791beddb8a540ef66bfe8f9e11cbb77")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap"
	"platform/ap/wireless"
	"platform/ap-daemons"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap"
	"chromeos/ap/wireless"
	"chromeos/ap-daemons"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap"
	"${S}/platform/ap/wireless"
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
	dolib "${OUT}/platform/ap/common/libcommand_response_proto.a"
	insinto /usr/lib/gen/ap/common
	doins "${OUT}/platform/ap/common/gen/ap/common/runtime_state_proto."*o
	doins "${OUT}/platform/ap/common/gen/ap/common/storage_proto."*o
	doins "${OUT}/platform/ap/common/gen/ap/common/stats_proto."*o
	doins "${OUT}/platform/ap/common/gen/ap/common/command_response_proto."*o

	insinto /usr/include/ap/common
	doins "${OUT}/gen/ap/common/"*.pb.h
}

src_test() {
	platform_test "run" "${OUT}/ap-common_unittest"
}
