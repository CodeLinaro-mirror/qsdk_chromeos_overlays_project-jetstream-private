# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("9585f81f9dee54dae82688d70661e1b58b351b29" "c888173d8d123a6c83e3bfb1cb84fbf3a674065e" "d25f7e97543fe8985d2bbe94db38a243003e424c" "369d052dba45dd835e2d6bf0db54a4f2d069892e" "acaaf1164b06377333eceeee0dffec75fb39a28e")
CROS_WORKON_TREE=("a57ce39efacdc8c34ea07412a9beacea1485519c" "288041b32444a0a8d801b6e64f3a4cff5cb905e5" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "746cbb84bf1595a8f749f1bbc5f04cca46078bfc" "a9a5a4c2e6de7f0aa5167f1686c37563f10afcf7")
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
