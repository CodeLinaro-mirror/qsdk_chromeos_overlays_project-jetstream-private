# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("4dc675d8ec4067118a440def2c2dc9a4f96d887e" "c9203cfa5fe40f379ba0af73cd8c9602c2604c89" "447e2812e0803a2edc6a652a660504e4918e3d02" "17ed7498b264468018e4e2c4d77a6c7d0e9c1245")
CROS_WORKON_TREE=("0d933f3b05830583b657e61eed24a84fd3e825ab" "b196282e72845edcfaacce5f5c599e12bf145cce" "cedaecbfc5723acaf3b7c7a946c87266be7ebfeb" "f4903802df3667cdd5bb8d7cff72c13ea507e4cf" "97191787bc1a9023ac1d6a1317249402fd2213fb")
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
}

src_test() {
	platform_test "run" "${OUT}/ap-net_unittest"
}

pkg_preinst() {
	enewuser ap-net-monitor
	enewgroup ap-net-monitor
}
