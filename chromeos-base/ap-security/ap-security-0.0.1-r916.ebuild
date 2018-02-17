# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("e2cb766c0050413e36953795e157613d15d606d3" "a1c8fb34c8e15026262dd5beb4ba32812bfb0136" "d25f7e97543fe8985d2bbe94db38a243003e424c" "b485857d49eb4f1109dc2cea3fccda807c37a77a" "32cc0090d7195ee194abf6b43232a6a9bf08e24e")
CROS_WORKON_TREE=("f277184bbe6e6c0d04453d639248afdbd6bf1a08" "226d2185dd774605798b0f7a51902af77a49c423" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "a1f47d185d3ffa35920b02076dbb1d5a7cd2ea33" "4b0b6b1aa14f2231ca1130c607202684f0fbc55f")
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
