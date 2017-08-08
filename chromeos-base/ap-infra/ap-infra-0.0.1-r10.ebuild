# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("738e2435c5e018849d0bf762240c9da51b450df7" "c2107953c88355f8bed3a49d5bda72c6878b5fb8" "dc69a611acb6f470ea42dec8e26ce6f9f817931f" "1e1d3c0d1fdcb9d1d295f4a11d6f94512d05945e")
CROS_WORKON_TREE=("f931e64bdf4ce43ac02b8a0c429c0d7bfe61bde7" "73ac0a1c9a7555af3896ca4b0c7d508ca1bffce7" "fa3867497bda1bf4b2927b9c76618788fb0428f4" "ab597ee7bca9ae206870e1935b870a14ea987ce9")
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
