# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("03c851a147801398e29d7ad4b8ff93ae4a9e1165" "2276ecf382ed1eda20348a5430792add110d20fc" "d2e11e088e13a78ebf7548d5c0240aa345a81e66")
CROS_WORKON_TREE=("ffb9796fc2f5a36a80c3405fc18e992a3659fa61" "231244c135ab037a4d6e1b1d907838ce024fbb20" "8753ceef32139f1a7fe27bcc1e0fea01e890e936")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap"
	"platform/ap-daemons"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap"
	"chromeos/ap-daemons"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap"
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
	go_proto_files="../common/storage.proto ../common/runtime_state.proto"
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

src_test() {
	cros-go_src_test

	# TODO(kemp): Push this into cros-go.eclass.
	if use profiling; then
		packages=$(cros_go list "${CROS_GO_TEST}")
		for package in ${packages}; do
			profile="$(tempfile)"
			go_test -coverprofile="${profile}" "${package}"
			directory="${T}/coverage/${package}"
			mkdir -p "${directory}"
			cros_go tool cover -html "${profile}" -o "${directory}/output.html"
			rm -f "${profile}"
		done
	fi

	# The emulator (used for our ARM boards) only bind mounts certain paths,
	# so the output much be placed here.
	export GCOV_PREFIX="/mnt/host/source/ap-daemons-coverage-tmp"

	# Strip off the first 9 directories of the output path.
	# /build/${BOARD}/var/cache/portage/chromeos-base/
	#     ap-daemons/out/Default
	export GCOV_PREFIX_STRIP="9"

	platform_test "run" "${OUT}/ap-daemons_unittest"

	if use profiling; then
		echo "Generating unit test coverage..."

		rsync -r "${GCOV_PREFIX}"/platform/ap-daemons/ \
			"${OUT}"/platform/ap-daemons/

		rm -f /tmp/lcov-*

		lcov --no-external --capture --initial \
			--directory "${OUT}"/platform/ap-daemons --directory \
			"${S}" --output-file /tmp/lcov-initial &>/dev/null
		lcov --external --capture --directory \
			"${OUT}"/platform/ap-daemons \
			--output-file /tmp/lcov-test &>/dev/null
		lcov --add-tracefile /tmp/lcov-initial --add-tracefile \
			/tmp/lcov-test --output-file /tmp/lcov-total \
			&>/dev/null
		lcov --extract /tmp/lcov-total "*/platform/ap-daemons/*" \
			-o /tmp/lcov-total &>/dev/null
		lcov --remove /tmp/lcov-total "*_test.cc" "*_mock.*" \
			"*/mock_*" "*_fake.*" "*/fake_*" \
			-o /tmp/lcov-total &>/dev/null

		output_path="/tmp/ap-daemons-coverage"
		rm -rf "${output_path}"
		mkdir "${output_path}"
		genhtml --prefix "${S}" --ignore-errors source /tmp/lcov-total \
			--output-directory="${output_path}" &>/dev/null

		echo "Coverage data located at: ${output_path}"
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
