# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("6c976ef165ee22ddf274035d16b8e2071b29cb0f" "00ec604d9e830723a554c885d55ba6e829a0937b" "d25f7e97543fe8985d2bbe94db38a243003e424c" "ff491e61087dbf2cb98a6701c3080f0b223bc7ca" "b5cc928ed17ff1c58bbf3bcef349218ba64e7fed")
CROS_WORKON_TREE=("805f2739dc5ba37e7a27801eb7f81f82c91ecd0b" "001b1b73cb424ad3f9c6878492f9049e7e4aed0c" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "f7447eb68e43d4b71a0fdd9d80c351fb7731d49d" "9112b412fb60f8799377403ba74747cd18d1f29a")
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
