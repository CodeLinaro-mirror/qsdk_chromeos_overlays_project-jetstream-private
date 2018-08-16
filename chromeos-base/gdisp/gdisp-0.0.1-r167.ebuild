# Copyright 2018 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("55b7c842d80b837b975fa860c2ef79115929d7b9" "a39333e31ffb50c13dbdc4a02ea48547674ea630")
CROS_WORKON_TREE=("4e4114644791259b1ab20d55e5669122a0347c12" "a41643467f4cea67b403504008ca3150142b8652")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/gdisp"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/platform/gdisp"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/gdisp"
)

PLATFORM_SUBDIR="gdisp"

DESCRIPTION="gDisp Generic Data Dispatching Framework"

inherit cros-workon platform

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"

IUSE="test"

RDEPEND="
	chromeos-base/libchrome
	dev-libs/grpc
	"

DEPEND="
	${RDEPEND}
	dev-cpp/gtest
	"

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/gdisp"
}

src_install() {
	dosbin "${OUT}/gdisp-broker"
}
