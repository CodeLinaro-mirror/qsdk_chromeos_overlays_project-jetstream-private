# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("1dc2a8dad807d4b125f518a6add1c41a1379a09b" "f324a654c95b9e3b16e898a2c21513e6e42c18bc")
CROS_WORKON_TREE=("df5b31b5cc8cf189a7e3dfe29803537f674c9f84" "0a31e33766fab7052fe93208a8f89c59872b8b5e")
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
	dev-libs/glib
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

	if use ap-init-ng; then
		dosbin "${OUT}"/ap-configure
	fi

	dosbin "${OUT}"/ap-controller
	dosbin "${OUT}"/ap-monitor
	dosbin "${OUT}"/default_config_builder
	dosbin "${OUT}"/logos
	dosbin "${OUT}"/upload_logs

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

		# TODO(kemp): Remove the existence check after 190068 goes in.
		if test -r "${OUT}"/defaults.pbf; then
			insinto /usr/share/ap
			doins "${OUT}"/defaults.pbf
		fi
	fi
}

src_test() {
	platform_test "run" "${OUT}/ap-daemons_unittest"
}
