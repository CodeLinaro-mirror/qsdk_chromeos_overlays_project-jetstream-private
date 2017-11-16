# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("184782774c44eb7debc99ed59899cc1ae2d9b22f" "e25da06df41f7207ccff3c43d24f53d0c0933b8d" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "66a3c9c5e75360b441eb855597ca8d97cd282230" "a51d370c0700eac1d6cd5b62a707a32861574f09")
CROS_WORKON_TREE=("87ba049a63b6c7fd6d6f39575c0b1f1beaacdf89" "2174ddd9ae796f9f839dcddecd231067141551cf" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "f670422c06d937b2f51937be58a4a3af856ad6a7" "aaf4806d863e4c42a216f01b5227f1b5ec65adc6")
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
