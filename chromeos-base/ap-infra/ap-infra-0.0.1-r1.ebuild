# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("6789d660471dc274a5d2f3007a9cc5fe2300f31c" "1665297b2c816702f598d6fc26a9d15dd6d96154" "dc69a611acb6f470ea42dec8e26ce6f9f817931f" "6b56548e942ded7a869dea5a01f4fcd9b065a099")
CROS_WORKON_TREE=("8a68e12f753264434ce38dd6a64d17658d46b6f2" "8a5514c5f8005a74b9a1898332756031de9ad323" "fa3867497bda1bf4b2927b9c76618788fb0428f4" "2e3f147efd624c0233881421e5543d881186936b")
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
}

src_test() {
	platform_test "run" "${OUT}/ap-api-server_unittest"
	platform_test "run" "${OUT}/ap-common_unittest"
}

pkg_preinst() {
	enewuser ap-api-server
	enewgroup ap-api-server
}
