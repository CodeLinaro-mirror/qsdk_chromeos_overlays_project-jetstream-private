# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ec3139fe1f5201521a199efd91f682001277433b" "a98f3d5ce7a34fdadecbc98f2c0db765e4fe3ca6" "5874c7cb3672439c91c036be6a05dbe4aa122466")
CROS_WORKON_TREE=("b3e63a704c409034fa4a95b2c78e4b35331e728e" "d16e4d4919d946014e1c2c8dcc967e9e6bb59fa6" "33e08ee0f367737e50eaa214a4785a3484d6a729")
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
	chromeos-base/speech-micro
	chromeos-base/shill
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

	dobin ${OUT}/vox-action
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
