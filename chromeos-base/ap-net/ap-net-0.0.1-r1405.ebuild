# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("3cc2a3bc0fb3a740ca76f39c71f2d60a849df2b8" "2b4dcc2dcfbfd9e3a490619f02447e982aedc240" "3b93cd5026a3ee58f56d637e3f69e36abf2d958a" "e6e663a2d5228b75caff9d9de4e181c9c55e06ef")
CROS_WORKON_TREE=("0a0fbef74ac40dc525a95f9339687c591f6a8534" "059a7f76cc0454c97e213622dce1337709655bb9" "468054d29a6afcb338ac337cbe1110363835ef1b" "c25b947f0b892cc022b8e879b9538e62ec000fea" "515552829481b243757ff12b1c4bae3c511a3646")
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
CROS_WORKON_SUBTREE=(
	"common-mk buffet"
	""
	""
	""
)

PLATFORM_SUBDIR="net"
DESCRIPTION="Jetstream Networking related daemons"

inherit cros-workon generate-upstart-conditions platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/libbrillo
	chromeos-base/libchrome
	dev-cpp/gflags
	sys-apps/dbus
  "

DEPEND="
	${RDEPEND}
	dev-cpp/gtest
	"

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/ap/net"
}

src_install() {
	insinto /etc/
	doins -r "${S}"/etc/*

	generate_upstart_conditions "${D}/etc/init/"*
	dosbin "${OUT}"/ap-net-monitor
	dobin "${OUT}"/ap-net-acc-manager
}

src_test() {
	platform_test "run" "${OUT}/ap-net_unittest"
}

pkg_preinst() {
	enewuser ap-net-monitor
	enewuser ap-net-acc-manager
	enewgroup ap-net-monitor
	enewgroup ap-net-acc-manager
}
