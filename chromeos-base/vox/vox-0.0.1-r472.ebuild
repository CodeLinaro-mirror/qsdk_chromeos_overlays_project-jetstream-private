# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("0b522b85877d3b42ff11e2df57eb271bd3aa9c7d" "fbcc794599106d87a0f62e3f98032697f7b094f8" "7133bc0fd52e4e0aae900e4f3d1d3f23696acf93")
CROS_WORKON_TREE=("b367a94bd6d78525258799397a02eb7ec6cddd25" "ca110d989c3719d86a5d04aec94425a60e9fb1ad" "7b7a388825c6f9c04dcf030dff2b9e3fb403510f")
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
