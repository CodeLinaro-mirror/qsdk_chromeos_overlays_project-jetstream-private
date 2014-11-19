# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("677c501684564eb14a8ffbeedc96b2e625e8cac5" "7e588d3261fd73fc92a6e273083505a39e78e626")
CROS_WORKON_TREE=("d2ea794429e7b7b3c4b4e8bc81bae651074b65e0" "359a94f7588e3f860fe2bc97cfeef1bcd124b00a")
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
IUSE="test ap-init-ng"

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

	dosbin "${OUT}"/ap-controller
	dosbin "${OUT}"/ap-monitor
	dosbin "${OUT}"/logos

	exeinto /usr/www/cgi-bin
	doexe "${S}"/www/cgi-bin/*.cgi

	insinto /etc
	doins "${S}"/gcd/apkeys.default

	insinto /etc/ap-controller
	doins "${S}"/controller/ap-controller.sh

	insinto /etc/init
	doins "${S}"/init/*

	if use ap-init-ng; then
		doins "${S}"/init-ng/*
	fi
}

src_test() {
	platform_test "run" "${OUT}/ap-daemons_unittest"
}
