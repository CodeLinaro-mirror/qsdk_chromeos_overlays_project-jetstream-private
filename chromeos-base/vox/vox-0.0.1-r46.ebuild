# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("3d070d1d269bcd586d487144f14c5efdadf03c64" "08042215b8fa22f69647c7bff8fa1388d7337445")
CROS_WORKON_TREE=("db070288fa6ce98485406a63de666e1a97ba1df8" "39f3c4874e3285eb55e6c7eedc3a49367140ee6c")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/vox"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/platform/vox"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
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
	chromeos-base/libchrome
	chromeos-base/speech-micro
	dev-libs/protobuf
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
