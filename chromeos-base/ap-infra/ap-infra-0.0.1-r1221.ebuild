# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("086ac8c78c91c3b64c2dcaab9a776a7ea9ac2889" "db9459a7b3d9a60885bef4db80f75920502ff903" "8e45da62fc6e80869f9f868409eb31de46062c16" "77d1335457b46df65411318124d5c728f2c4602b" "8a7430a1512a9529ad1e307d41abc8b12042b233")
CROS_WORKON_TREE=("7bcd83907690430e66b5a71e2dc849fa4b3e41b0" "9497e74352fff1e2b361dd89d743999dc8aec806" "28df043164b6bed9ad276e61d68a59be2d1d83cc" "07537eba36450dbfb484b4e4956559f017cf813b" "0491ab025eee5438535f319238dcc33b4f3edaa6" "cef76e3019f4661bf8b7d7185ca65a6218b3b0c9")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap"
	"platform/ap/wireless"
	"platform/ap-daemons"
	"partner_private/qca-hal"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap"
	"chromeos/ap/wireless"
	"chromeos/ap-daemons"
	"chromeos/vendor/qca-hal"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap"
	"${S}/platform/ap/wireless"
	"${S}/platform/ap-daemons"
	"${S}/partner_private/qca-hal"
)
# TODO(crbug.com/809389): Avoid directly including headers from other packages.
CROS_WORKON_SUBTREE=(
	"common-mk buffet"
	""
	""
	""
	""
)

PLATFORM_SUBDIR="ap-infra"
DESCRIPTION="Jetstream infrastructure daemons and libs shared across products"

inherit cros-workon platform user generate-upstart-conditions

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/attestation
	chromeos-base/buffet
	chromeos-base/libbrillo
	chromeos-base/libchrome
	chromeos-base/metrics
	chromeos-base/shill
	chromeos-base/webserver
	dev-cpp/gflags
	dev-libs/protobuf
	!chromeos-base/ap-flags
	!chromeos-base/ap-monlog
	"

DEPEND="
	${RDEPEND}
	dev-cpp/gtest
	"

src_unpack() {
	s="${S}"
	platform_src_unpack
	S="${s}/platform/ap"
}

src_prepare() {
	cp "${s}/partner_private/qca-hal/hal" "${s}/platform/ap/" -r
}

src_install() {
	dosbin "${OUT}"/ap-api-server
	dosbin "${OUT}"/ap-csi
	dosbin "${OUT}"/ap-attestation-client
	dosbin "${OUT}"/ap-diagnostics
	dosbin "${OUT}"/ap-flags
	dosbin "${OUT}"/ap-hal
	dosbin "${OUT}"/ap-monlog
	dosbin "${OUT}"/ap-pipe-reader
	dosbin "${OUT}"/hal-client

	insinto /etc/
	doins -r "${S}"/rootfs_overlay/cros/etc/*

	insinto /etc/ap/
	doins -r "${OUT}"/job_triggers

	generate_upstart_conditions "${D}/etc/init/"*
}

src_test() {
	platform_test "run" "${OUT}/ap-infra_unittests"
}

pkg_preinst() {
	enewuser ap-api-server
	enewuser ap-csi
	enewuser ap-diagnostics
	enewuser ap-flags
	enewuser ap-hal
	enewuser ap-monlog
	enewuser ap-pipe-reader
	enewgroup ap-api-server
	enewgroup ap-csi
	enewgroup ap-diagnostics
	enewgroup ap-flags
	enewgroup ap-hal
	enewgroup ap-monlog
	enewgroup ap-pipe-reader
}
