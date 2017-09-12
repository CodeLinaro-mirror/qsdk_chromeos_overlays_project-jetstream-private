# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("d52b5f015749c9ccec036c31f3ea90917535236a" "c888173d8d123a6c83e3bfb1cb84fbf3a674065e" "d25f7e97543fe8985d2bbe94db38a243003e424c" "369d052dba45dd835e2d6bf0db54a4f2d069892e" "01ab81e76c4fd3a284aa168c7d123b4b6b0f7a88")
CROS_WORKON_TREE=("4099a81fa98bc8fa59ade3b220e444ab5ea60959" "288041b32444a0a8d801b6e64f3a4cff5cb905e5" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "746cbb84bf1595a8f749f1bbc5f04cca46078bfc" "624e7e543b1af910815bcff461559521f5f8f7c4")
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
