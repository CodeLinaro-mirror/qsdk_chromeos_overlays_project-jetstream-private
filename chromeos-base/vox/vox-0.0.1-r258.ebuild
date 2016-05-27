# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("7d89618513b976e203a6d39a7e071c88e96a84bd" "6e6f6bf45d33ff4ddec79156ac3f304fc59c2f18" "7236753901fd9da36384dd60f305e0b6fc5ce0f6")
CROS_WORKON_TREE=("fc702b9be505dcc4f59cdb8cddc0de64d2cd4943" "d00a6c781d9c02f6cb55381fee93806a6b4fc802" "8f5d8062fe2fb3cb4562909d74c64a2a5513c766")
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
