# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("81582ddc9d1b76609f7c21916ce117b5cd0eb5b5" "91c1c3abd90828ec55ca9bc9ca9feda76b6d6683" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "345464fea2c7f77729c8a599600d7e468263b9c6" "e6c4c5d795534d2bdcf1290b6642aea1b463b247")
CROS_WORKON_TREE=("403dee5d2b1379bce1e60eecdede9303233122a1" "1b17c1deb6b0188abc7025ab4f2d8be152ab64cd" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "dabb1f4351965056e15ad7780bc5d13f51070441" "4da643206d0c869e91fa9e386f2f49528372ef0a")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap"
	"platform/ap/security"
	"platform/ap/wireless"
	"platform/ap-daemons"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap"
	"chromeos/ap/security"
	"chromeos/ap/wireless"
	"chromeos/ap-daemons"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap"
	"${S}/platform/ap/security"
	"${S}/platform/ap/wireless"
	"${S}/platform/ap-daemons"
)

PLATFORM_SUBDIR="security"

DESCRIPTION="Jetstream security daemons and scripts."

inherit cros-workon platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/libbrillo
	chromeos-base/libchrome
	chromeos-base/metrics
	chromeos-base/shill
	chromeos-base/webserver
	dev-libs/re2
	sys-apps/dbus
	"

DEPEND="${RDEPEND}"

src_compile() {
	platform_src_compile
}

src_unpack() {
	local root="${S}"
	platform_src_unpack
	S="${root}/platform/ap/security"
}

src_install() {
	insinto /etc/
	doins -r "${S}"/etc/*
}

src_test() {
	platform_test "run" "${OUT}/ap-security_unittest"
}
