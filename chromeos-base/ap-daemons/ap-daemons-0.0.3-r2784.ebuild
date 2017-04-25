# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("bcd325ac971915ea92304b7a7325296cbfde4b6d" "5d99f49cf6a13b028421b99a748c050e3359f7b7" "c6e7a530081cd590571e1270d6dde0f222decabf" "dd59d526666b9bc030c16962f3ad5c57e4c02f70")
CROS_WORKON_TREE=("7e193f24ad85cda1ddd1365823e6cff58a2f7ea8" "7f3af434294da90fda42658dc627d488f07da347" "82bb2f782123abc9ef081640f07db4c5e8f54d8e" "9ac99b27038438e23fb255c4dae728bb84a26c47")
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
IUSE="test profiling"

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
	go_proto_files="../../ap/common/storage.proto ../common/runtime_state.proto"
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
	dosbin "${OUT}"/ap-wifiblaster-daemon
	dosbin "${OUT}"/shill-configure
	dosbin "${OUT}"/speed-test
	dosbin "${OUT}"/whisper
	dosbin "${OUT}"/wifiblaster

	insinto /etc/
	doins -r "${S}"/etc/*

	generate_upstart_conditions "${D}/etc/init/*"

	insinto /usr/share/ap
	doins "${OUT}"/device_configuration_defaults.pbf

	insinto /usr
	doins -r "${S}"/usr/*

	mkdir -p ${D}/etc/ap

	cros-go_src_install

	if use profiling; then
		input="${T}/coverage"
		if [ -e "${input}" ]; then
			output="/usr/share/profiling/${PN}"
			insinto "${output}"
			doins -r "${input}"
			elog "Go coverage data is installed under: ${output}"
		fi
	fi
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
	enewgroup dnsmasq
	enewgroup hostapd
	enewgroup leds
	enewgroup minissdpd
	enewgroup miniupnpd
	enewgroup wpa_supplicant
}
