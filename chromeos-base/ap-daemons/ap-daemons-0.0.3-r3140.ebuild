# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("387db4001ba93746a81ca85b1a80a03be1390a82" "19df9376c0d68058fa02f1b5db0b74cff0a0f1a8" "dc69a611acb6f470ea42dec8e26ce6f9f817931f" "0517170c096ecb0d3a978fa6e9c0d105b2144de5")
CROS_WORKON_TREE=("5dfef42d443195fe50b36abb9d170127db694dd6" "db90114a9aff8f52f1611ea3678070a2bd36e419" "fa3867497bda1bf4b2927b9c76618788fb0428f4" "3b13940e3cb0be77850673cfcb0e14c95f0ecbcc")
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

PLATFORM_SUBDIR="ap-daemons"

DESCRIPTION="WiFi Access point daemons"

CROS_GO_BINARIES=(
	"chromeos/ap/ap-dns"
	"chromeos/ap/ap-pipe-reader"
	"chromeos/ap/ap-ecm-manager"
	"chromeos/ap/ap-group-monitor"
	"chromeos/ap/ap-wifi-manager"
	"chromeos/ap/tools/ap-show"
	"chromeos/ap/pfd"
)

CROS_GO_TEST=(
	"chromeos/ap/..."
)

inherit cros-workon generate-upstart-conditions platform cros-go user udev

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"

IUSE="test"

RDEPEND="
	chromeos-base/attestation
	chromeos-base/buffet
	chromeos-base/chromeos-minijail
	chromeos-base/cryptohome
	chromeos-base/libbrillo
	chromeos-base/shill
	chromeos-base/power_manager
	chromeos-base/power_manager-client
	chromeos-base/update_engine
	chromeos-base/webserver
	dev-cpp/gflags
	dev-cpp/glog
	dev-libs/glib
	dev-libs/libnl
	dev-libs/openssl
	dev-libs/protobuf
	dev-libs/re2
	media-sound/adhd
	net-misc/curl
	net-misc/socat
	net-misc/wget
	net-wireless/iw
	sys-apps/dbus
	sys-apps/iproute2
	virtual/jetstream-platform-settings
	virtual/jetstream-platform-support
	!<chromeos-base/chromeos-ap-0.0.2
	"

DEPEND="
	${RDEPEND}
	chromeos-base/ap-common-go
	dev-cpp/gtest
	dev-go/dbus
	dev-go/net
	dev-go/protobuf
	"

src_compile() {
	platform_src_compile

	# go_proto_files must contain all proto definitions needed by Go binaries,
	# relative to the 'src' directory.
	go_proto_files="../../ap/common/storage.proto ../../ap/common/runtime_state.proto"
	go_proto_package=chromeos/ap/proto

	# replace newlines with ':' to concatenate paths.
	proto_paths=$(dirname ${go_proto_files} | sed -e ':a;N;$!ba;s/\n/:/g' )

	pushd "${S}/src"

	mkdir "./${go_proto_package}"
	protoc --go_out=import_path="${go_proto_package}:./${go_proto_package}" --proto_path="${proto_paths}" ${go_proto_files}
	protoc --go_out="./" \
			"chromeos/ap/ap-group-monitor/internal/broadcast/packet/packet.proto"
	popd

	cros-go_src_compile
}

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/ap-daemons"
}

src_install() {
	dosbin "${OUT}"/ap-av
	dosbin "${OUT}"/ap-certificate
	dosbin "${OUT}"/ap-configure
	dosbin "${OUT}"/ap-controller
	dosbin "${OUT}"/ap-get-setup-setting
	dosbin "${OUT}"/ap-ipv6-daemon
	dosbin "${OUT}"/ap-light-control
	dosbin "${OUT}"/ap-monitor
	dosbin "${OUT}"/ap-reflector
	dosbin "${OUT}"/ap-ui-server
	dosbin "${OUT}"/ap-update-manager
	dosbin "${OUT}"/ap-vorlon-client
	dosbin "${OUT}"/fake-vorlon-manager
	dosbin "${OUT}"/fake-rodizio
	dosbin "${OUT}"/shill-configure
	dosbin "${OUT}"/speed-test
	dosbin "${OUT}"/whisper

	insinto /etc/
	doins -r "${S}"/etc/*

	generate_upstart_conditions "${D}/etc/init/*"

	insinto /usr/share/ap
	doins "${OUT}"/device_configuration_defaults.pbf

	insinto /usr
	doins -r "${S}"/usr/*

	mkdir -p ${D}/etc/ap

	cros-go_src_install
}
src_test() {
	cros-go_src_test

	platform_test "run" "${OUT}/ap-daemons_unittest"
}

pkg_preinst() {
	enewuser ap-certificate
	enewuser ap-controller
	enewuser ap-dns
	enewuser ap-group-monitor
	enewuser ap-ipv6
	enewuser ap-monitor
	enewuser ap-pfd
	enewuser ap-reflector
	enewuser ap-update-manager
	enewuser ap-wifi-manager
	enewuser ap-vorlon-client
	enewuser dnsmasq
	enewuser hostapd
	enewuser minissdpd
	enewuser miniupnpd
	enewuser wpa_supplicant
	enewgroup ap-certificate
	enewgroup ap-controller
	enewgroup ap-dns
	enewgroup ap-group-monitor
	enewgroup ap-ipv6
	enewgroup ap-monitor
	enewgroup ap-pfd
	enewgroup ap-reflector
	enewgroup ap-update-manager
	enewgroup ap-wifi-manager
	enewgroup ap-vorlon-client
	enewgroup dnsmasq
	enewgroup hostapd
	enewgroup leds
	enewgroup minissdpd
	enewgroup miniupnpd
	enewgroup wpa_supplicant
}
