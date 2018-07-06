# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("1afeb037743e0a33f098a88ecc608d9c5d03eb18" "23b70eec3c75bbd92d94a8a87e6e23ae35f93a8f" "007ef4bf9a133dcc40b95780522b157cb5160143" "4cbf619ae7389d6e4d53b082cc8e78b4b92cd2df" "50f32e1480bf8662563016cd516e07783ab83b0b")
CROS_WORKON_TREE=("85db6764c18b2cd6e849d2c5e5cd3138c23f3563" "c47ce17035d4c2a68c232d10aaa4bd0e6456e2e9" "911f505f9cd815d3700f891efd5dc7a3e3c7a80a" "a94617ac6d0a080e390fcdedb5abbdd74b3d257c" "72553d2af0c050da180ed055c837cced6b7875e2" "e6255f9eb4ac8a714707e4816b71f91e048037f2")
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
# TODO(crbug.com/809389): Avoid directly including headers from other packages.
CROS_WORKON_SUBTREE=(
	"common-mk buffet"
	""
	""
	""
	""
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
	chromeos-base/ap-infra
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
