# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("5e076a1bf7d2161751e27d73f4585f43663c284b" "9c9be7353d542bec8f1136c15b00796c6de146be" "d25f7e97543fe8985d2bbe94db38a243003e424c" "c6a24801e974e3b747bf3ac58c1da7405078a66c" "6b25a0bb98eaa61896f290fbf0a75ece3705d401")
CROS_WORKON_TREE=("1ff1e008cb55b5be1834f91eee02b609e7cb4838" "54d7a6d60a66609eed35556c2753ef072b2bc7bf" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "ca4d35a82b823a65d2011cfa05b190b943e029a4" "e2300e29eff05b3d1375c52ad48727e4cf7b0517")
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
