# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("52a44595a3f9ab4ab2a263d74312acb37219f691" "9cb7a21e9fe9271abe8d4c6d35987195257c78d4" "f9a3fe399012b6e682ba1d0be80db734cc48b328" "2c5333e712fe3da93683dd64c6739b895adcbd6d")
CROS_WORKON_TREE=("a3acfebb590e98471be888ab0c9ec6a68e0a7659" "23512d9314e630f8bfcb75569823cb9f0c32e6bd" "bc75d5ee27bf2e450371304f30811f23bc77edee" "8b50b513a31bdc7ca887170241922e68ec988b2d")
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
	chromeos-base/libchrome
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
	dosbin "${S}"/rootfs_overlay/cros/etc/jetstream-cleanup-logs
	dosbin "${S}"/rootfs_overlay/cros/etc/jetstream-update-stats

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
