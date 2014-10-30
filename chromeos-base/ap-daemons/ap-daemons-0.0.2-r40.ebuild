# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("8360326f8739bc4b4d6ff760bb4268e9f46f52be" "93b4a80a40681320152cc598abdc6766fb6f48d5")
CROS_WORKON_TREE=("819c4a86c93aa904ab1c8b5b98a7a403820a824a" "7838223cc055dec5bac5ed947b2a06e73cfd014d")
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
	dosbin "${OUT}"/ap-monitor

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
