# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("837c74a6dec801f5b277f6c543e524bda499ae70" "e9595b05c113101e27baea7d958e978229aee3a1" "b893b6a7de39fc0f306ff14c617390a70c4f5d1b")
CROS_WORKON_TREE=("fa393fa372e642ec4da1ff986ee5a6aac0cb6c49" "65a08d2f1607c77ea854ac2487a9c4ea1fbe6364" "0cccecea0ea96e30e5e7bba27755723532652864")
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
