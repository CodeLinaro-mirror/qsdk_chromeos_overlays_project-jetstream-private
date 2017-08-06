# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("56eacb23c0aeac4ba9bb0aa1d537c92889d6567c" "4295870ccd06d675555ce8f5b1e67f94138d3f94" "dc69a611acb6f470ea42dec8e26ce6f9f817931f" "796b373f8aaed6012acb5585bb00a8c861a4b606")
CROS_WORKON_TREE=("bfda8a1bc85345cbd2104a6527e720148280764c" "bac3ac76168ad529999b149996b0a60eb02b89fe" "fa3867497bda1bf4b2927b9c76618788fb0428f4" "3ec7d9ca59ec63fbbfee499fd0e939cb7a672b31")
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

PLATFORM_SUBDIR="ap-infra"
DESCRIPTION="Jetstream infrastructure daemons and libs shared across products"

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
	"

DEPEND="
	${RDEPEND}
	dev-cpp/gtest
	"

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/ap"
}

src_install() {
	dosbin "${OUT}"/ap-api-server
	dosbin "${OUT}"/ap-attestation-client
	dosbin "${OUT}"/ap-diagnostics
}

src_test() {
	platform_test "run" "${OUT}/ap-api-server_unittest"
	platform_test "run" "${OUT}/ap-common_unittest"
	platform_test "run" "${OUT}/ap-diagnostics_unittest"
}

pkg_preinst() {
	enewuser ap-api-server
	enewuser ap-diagnostics
	enewgroup ap-api-server
	enewgroup ap-diagnostics
}
