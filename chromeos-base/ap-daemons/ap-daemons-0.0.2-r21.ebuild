# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ca5e871bd091ae6283f3cc202caf886a242a4015" "de2ecdbf10420a2e1b3ea4039658613179deb3d0")
CROS_WORKON_TREE=("4a9426cf8041494e63caba0ae3b69e709b504b17" "99a3afa6b2150b0c88d03c03bad6a1cee9f4b732")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap-daemons"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap-daemons"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap-daemons"
)

PLATFORM_SUBDIR="ap-daemons"

# TODO(kemp): Disable this when the talk build is fixed or removed.
CROS_WORKON_CLANG=0

DESCRIPTION="WiFi Access point daemons"

inherit cros-workon platform

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/libchromeos
	dev-cpp/gflags
	dev-cpp/glog
	dev-libs/jsoncpp
	dev-libs/libnl
	dev-libs/openssl
	dev-libs/protobuf
	net-misc/curl
	sys-apps/dbus
	sys-apps/iproute2
	"

DEPEND="
	${RDEPEND}
	dev-cpp/gtest
	"

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/ap-daemons"
}

src_install() {
	dosbin "${OUT}"/gcd
	dosbin "${OUT}"/gcmd
	dosbin "${OUT}"/gctl
	dosbin "${OUT}"/gmond

	dosbin "${OUT}"/ap-controller

	exeinto /usr/www/cgi-bin
	doexe "${S}"/www/cgi-bin/*.cgi

	insinto /etc
	doins "${S}"/gcd/apkeys.default

	insinto /etc/init
	doins "${S}"/init/*
}

src_test() {
	platform_test "run" "${OUT}/ap-daemons_unittest"
}
