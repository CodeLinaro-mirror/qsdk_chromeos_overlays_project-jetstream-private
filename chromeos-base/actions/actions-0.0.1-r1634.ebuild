# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("2331edf33fc739c1915daad5c0fadc8712d5dbe8" "e5c0dc04fd6e28592c49bcfbff5125e367b9425e" "a1c8fb34c8e15026262dd5beb4ba32812bfb0136" "b485857d49eb4f1109dc2cea3fccda807c37a77a" "32cc0090d7195ee194abf6b43232a6a9bf08e24e")
CROS_WORKON_TREE=("b6bdc2647226894a682ba5437853e41d35567d10" "12b9cb23953ccdf1eb24b55a10cfd45af654f737" "226d2185dd774605798b0f7a51902af77a49c423" "a1f47d185d3ffa35920b02076dbb1d5a7cd2ea33" "4b0b6b1aa14f2231ca1130c607202684f0fbc55f")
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
