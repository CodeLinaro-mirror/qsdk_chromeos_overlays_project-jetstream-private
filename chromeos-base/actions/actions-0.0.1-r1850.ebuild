# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("bdce8d9c094d39e4a26277bdfa4ae4c1c1b9dfb4" "0b6b1e62971ea12c113a5cce05c9a779ae825f07" "407b3ed63f413230c523d36595afa46c523176ff" "f2973d3e055faf6e8624e80b3d4a12988fae53ba" "7332793cf35179af57a5d9c8176f861c5d623035")
CROS_WORKON_TREE=("493f8afe7e7b936b53a0710c6b4c73c225f4a02b" "6b3505e65ae735b5fa984a0c3c3a03a57e3d5a71" "d06d09d61f4a159c6573cbadfe12f47d1b531a32" "3466a83092ab780ab06e883ecc14d56790ce9fd2" "f82e66a88934c2fc509aff696e039a92c08fe2a9")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/actions"
	"platform/ap"
	"platform/ap/wireless"
	"platform/ap-daemons"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/platform/actions"
	"chromeos/ap"
	"chromeos/ap/wireless"
	"chromeos/ap-daemons"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/actions"
	"${S}/platform/ap"
	"${S}/platform/ap/wireless"
	"${S}/platform/ap-daemons"
)

PLATFORM_SUBDIR="actions"
DESCRIPTION="Jetstream Actions Daemons"

inherit cros-workon generate-upstart-conditions platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/buffet
	chromeos-base/libbrillo
	chromeos-base/metrics
	chromeos-base/shill
	chromeos-base/webserver
	dev-libs/protobuf
	"

DEPEND="
	${RDEPEND}
	dev-cpp/gtest
	"

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/actions"
}

src_install() {
	insinto /etc/
	doins -r "${S}"/etc/*

	generate_upstart_conditions "${D}/etc/init/"*

	dosbin ${OUT}/ap-cloud-actions
	dosbin ${OUT}/ap-local-actions
	dosbin ${OUT}/actions-api-server
}

src_test() {
	platform_test "run" "${OUT}/actions_unittest"
}

pkg_preinst() {
	enewuser ap-cloud-actions
	enewuser ap-local-actions
	enewuser actions-api-server
	enewgroup ap-cloud-actions
	enewgroup ap-local-actions
	enewgroup actions-api-server
}
