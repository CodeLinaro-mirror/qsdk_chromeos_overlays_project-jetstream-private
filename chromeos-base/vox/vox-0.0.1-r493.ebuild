# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("35bc4ddd26a922ed29a01f0660d006243817fbfd" "658c8163bb9486532a3c4a10c1d98df5235b1fe8" "7133bc0fd52e4e0aae900e4f3d1d3f23696acf93")
CROS_WORKON_TREE=("fb442511473dfee647a721548a336841bca89617" "56a7debf049ef26b57adaa712b5e3a4a8273e684" "7b7a388825c6f9c04dcf030dff2b9e3fb403510f")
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
