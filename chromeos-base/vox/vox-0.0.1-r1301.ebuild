# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("2e269ab2448456d742a342401b29bc09b4a94a70" "289cc42d992b63cfd4db35c217158c0cbfc52610" "7133bc0fd52e4e0aae900e4f3d1d3f23696acf93")
CROS_WORKON_TREE=("15c5d95738f819cd6cabd6b2582692a0d82d2f84" "0649705ec6968c23135af6ed8cc8e03faf25465f" "7b7a388825c6f9c04dcf030dff2b9e3fb403510f")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap-daemons"
	"platform/vox"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap-daemons"
	"chromeos/platform/vox"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap-daemons"
	"${S}/platform/vox"
)

PLATFORM_SUBDIR="vox"
DESCRIPTION="Jetstream Voice Daemons"

inherit cros-workon generate-upstart-conditions platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/ap-daemons
	chromeos-base/buffet
	chromeos-base/libbrillo
	chromeos-base/metrics
	chromeos-base/speech-micro
	chromeos-base/webserver
	dev-cpp/gflags
	dev-libs/protobuf
	media-libs/alsa-lib
	media-libs/flac
	media-video/ffmpeg
	"

DEPEND="
	${RDEPEND}
	dev-cpp/gtest
	"


src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/vox"
}

src_install() {
	mkdir -p "${D}"/var/lib/vox

	insinto /usr/
	doins -r "${S}"/usr/*

	insinto /usr/share/vox/
	doins "${OUT}"/recognizer_configuration_defaults.pbf

	insinto /etc/
	doins -r "${S}"/etc/*

	generate_upstart_conditions "${D}/etc/init/*"

	dobin ${OUT}/vox-api-server
	dobin ${OUT}/vox-recognizer
	dobin ${OUT}/vox-recognizer-configure
}

src_test() {
	platform_test "run" "${OUT}/vox_unittest"
}

pkg_preinst() {
	enewuser vox-recognizer
	enewuser vox-api-server
	enewgroup vox-recognizer
	enewgroup vox-api-server
}
