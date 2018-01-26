# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("1593f1abca9f3c27dfa40b7e6978b79778fb2592" "75dbfb51c5062f79dc4f7dddf80abe3ae8db8660" "56e490c12340db8f68fb703cc112bbf73b8db363" "e14d3d9e8a67841c280744466daa8cfedac4c3ad")
CROS_WORKON_TREE=("b98de591f6bc9ce6d35b6d9fd303f935ddca1aab" "5988ce0125eb546234b42aeacfa1d49aa23798e1" "e8774d5f4a9a74c64ef0561c48724a63e82d380a" "8fbc0d614fd03710e324886bc3cb27957cccb6cd")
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
	"chromeos/ap/ap-ecm-manager"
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
	chromeos-base/cryptohome
	chromeos-base/libbrillo
	chromeos-base/minijail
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
	dosbin "${OUT}"/ap-rodizio
	dosbin "${OUT}"/ap-ui-server
	dosbin "${OUT}"/ap-update-manager
	dosbin "${OUT}"/ap-vorlon-client
	dosbin "${OUT}"/fake-vorlon-manager
	dosbin "${OUT}"/fake-rodizio
	dosbin "${OUT}"/rodizio_client
	dosbin "${OUT}"/shill-configure
	dosbin "${OUT}"/speed-test
	dosbin "${OUT}"/whisper
	dosbin "${OUT}"/ap-health-monitor

	insinto /etc/
	doins -r "${S}"/rootfs_overlay/cros/etc/*

	generate_upstart_conditions "${D}/etc/init/"*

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
	enewuser ap-ipv6
	enewuser ap-monitor
	enewuser ap-pfd
	enewuser ap-reflector
	enewuser ap-rodizio
	enewuser ap-health-monitor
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
	enewgroup ap-ipv6
	enewgroup ap-monitor
	enewgroup ap-pfd
	enewgroup ap-reflector
	enewgroup ap-rodizio
	enewgroup ap-health-monitor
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
