# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("1dea03fe8cf67564eafbf6a1d21cc020928dcef4" "5ab2515c89efdf4e564fe92bc497470a2376af11")
CROS_WORKON_TREE=("bc151dc7aa2fb304cb0850f6d0c4dd26c780e871" "9eb1e7392b75f2d42a3797511418bd4d66c520d3")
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

inherit cros-workon platform user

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

	dobin ${OUT}/vox-action
	dobin ${OUT}/vox-recognizer
}

src_test() {
	platform_test "run" "${OUT}/vox_unittest"
}
