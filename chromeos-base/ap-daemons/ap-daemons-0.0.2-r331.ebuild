# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("db9376c42ff92c2c6327c17070564e24adcc9041" "a4b231cd74819032a03f8fdc08caabdea0ca6e9f")
CROS_WORKON_TREE=("ad9e37588c62333ea923f0e35bd9f2422ada116e" "243ea9b5fe8ce2805c93e48db8548e0b373cc82d")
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
IUSE="test ap-buffet"

RDEPEND="
	ap-buffet? ( chromeos-base/buffet )
	chromeos-base/libchromeos
	chromeos-base/libwebserv
	chromeos-base/shill
	dev-cpp/gflags
	dev-cpp/glog
	dev-libs/glib
	dev-libs/jsoncpp
	dev-libs/libnl
	dev-libs/openssl
	dev-libs/protobuf
	net-misc/curl
	net-misc/socat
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
	dosbin "${OUT}"/gctl

	dosbin "${OUT}"/ap-configure
	dosbin "${OUT}"/ap-controller
	dosbin "${OUT}"/ap-monitor
	dosbin "${OUT}"/logos
	dosbin "${OUT}"/shill-configure
	dosbin "${OUT}"/upload_logs

	dosbin "${OUT}"/boostd

	exeinto /usr/www/cgi-bin
	doexe "${S}"/www/cgi-bin/*.cgi

	insinto /etc
	doins "${S}"/gcd/apkeys.default

	insinto /etc/ap-controller
	doins "${S}"/controller/ap-controller.sh

	insinto /etc/init
	if [ -d "${S}"/etc/init ]; then
		doins "${S}"/etc/init/*
	else
		doins "${S}"/init-ng/*
	fi

	insinto /etc/buffet/commands
	doins "${S}"/etc/buffet/commands/*

	insinto /etc/buffet/states
	doins "${S}"/etc/buffet/states/*

	insinto /usr/share/ap
	doins "${OUT}"/defaults.pbf
	doins "${OUT}"/device_configuration_defaults.pbf

	mkdir ${D}/etc/ap
	if use ap-buffet; then
		touch ${D}/etc/ap/use-buffet
	fi
}

src_test() {
	platform_test "run" "${OUT}/ap-daemons_unittest"
}
