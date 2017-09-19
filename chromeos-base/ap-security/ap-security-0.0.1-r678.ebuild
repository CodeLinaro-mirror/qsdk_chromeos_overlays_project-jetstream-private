# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("9e03e17ae00cb1407849e7a87f75ea14104e9401" "e4f0bdd3cd2ae03f035267f5e9327e30b3b523b6" "d25f7e97543fe8985d2bbe94db38a243003e424c" "494ef6ce12bb6ad19542044d0141477715935732" "7e58cee4a7ecae8f2cb163d965400661f9a77e6d")
CROS_WORKON_TREE=("abd5d9b56c134ebd4ca89e44c94cafa8304626f2" "89da3f62319f7cacb0adb0d4235086665d567dac" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "443ebeba603cfc5154612a8334697ed2680a2f35" "eae3e3f85f1f9a58fb47057de04a499832b93ffe")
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
