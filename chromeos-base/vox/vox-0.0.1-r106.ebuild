# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("98e1516a40e126465e2cd7a10d65fdfb1610de70" "62fd7c99e0df28f133511c8f86055229996e6510" "2080e8b6a56fad88e413f9de4d0a246bf3e22271")
CROS_WORKON_TREE=("0079025f2b825e7d84d04b67d6efc52f37393173" "cf5dc8bb29e160a4ba86622e06ce3e05c7d7dfdd" "2c5b63c1ffb4558699b4ae896add857d02cdb9fa")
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
	dev-libs/protobuf
	media-libs/alsa-lib
	media-libs/flac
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
	dobin ${OUT}/recognizer-tool

	insinto /usr/
	doins -r "${S}"/usr/*

	insinto /usr/share/vox/
	doins "${OUT}"/recognizer_configuration_defaults.pbf

	insinto /etc/
	doins -r "${S}"/etc/*

	generate_upstart_conditions "${D}/etc/init/*"

	dobin ${OUT}/vox-recognizer
	dobin ${OUT}/hotword-tool
}

src_test() {
	platform_test "run" "${OUT}/vox_unittest"
}

pkg_preinst() {
	enewuser vox-recognizer
	enewgroup vox-recognizer
}
