# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ae01678a644bc3921b3e3504517fa273ec64b2ab" "61282639309ad4da7c9fd3c3f836d4caf0390b1f" "d25f7e97543fe8985d2bbe94db38a243003e424c" "ab72dfd8f3e93daa467c04369107027a44d9fda6" "2f447a44a0822a2f514a0aafe373a50744e570a8")
CROS_WORKON_TREE=("4434d7fd35e9e138d76ffc2f31a72b5fd87b0da5" "8896c41debea1f2cafa813463e91dba6e630d132" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "87d59ef9cdd3931cb0f44e0eb6af2baad5527b2b" "9ad4ef37425c88143d4d5fdb0bb0867eb9b10561")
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
