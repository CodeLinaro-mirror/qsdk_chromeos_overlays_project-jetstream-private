# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ac94e9b68c735d55e62802473fd04c0cb488d231" "a3c2d0e3619669911442143d606c6121f65de619" "9ad40806f3916eeef1dd19dade43b76c4b2d38d7" "8b0d84b4aee5679d4a242fec007a32a05db7dbce")
CROS_WORKON_TREE=("dac8a3f3ea14071f54f4ab2d5b880b1f4eb8aeb5" "7d2123cdc6c475f8d1431782f07eb2f27ef26280" "d6b7610a51d3710983c981ae59d23695f177eb54" "cfb2e38abc27bdae7f7f4b49a07f7b2eaa51645b")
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
	chromeos-base/ap-common
	chromeos-base/ap-monlog
	chromeos-base/attestation
	chromeos-base/buffet
	chromeos-base/chromeos-minijail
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

	pushd "${S}/src"

	mkdir "./${go_proto_package}"
	for file in ${go_proto_files}; do
		protoc --go_out=import_path="${go_proto_package}:./${go_proto_package}" \
				-I $(dirname "${file}") "${file}"
	done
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
	dosbin "${OUT}"/ap-api-server
	dosbin "${OUT}"/ap-attestation-client
	dosbin "${OUT}"/ap-av
	dosbin "${OUT}"/ap-configure
	dosbin "${OUT}"/ap-controller
	dosbin "${OUT}"/ap-diagnostics
	dosbin "${OUT}"/ap-get-setup-setting
	dosbin "${OUT}"/ap-group-manager
	dosbin "${OUT}"/ap-ipv6-daemon
	dosbin "${OUT}"/ap-light-control
	dosbin "${OUT}"/ap-monitor
	dosbin "${OUT}"/ap-reflector
	dosbin "${OUT}"/ap-ui-server
	dosbin "${OUT}"/ap-update-manager
	dosbin "${OUT}"/ap-vorlon-client
	dosbin "${OUT}"/fake-vorlon-manager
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
	enewuser ap-api-server
	enewuser ap-controller
	enewuser ap-diagnostics
	enewuser ap-dns
	enewuser ap-group-manager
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
	enewgroup ap-api-server
	enewgroup ap-controller
	enewgroup ap-diagnostics
	enewgroup ap-dns
	enewgroup ap-group-manager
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
