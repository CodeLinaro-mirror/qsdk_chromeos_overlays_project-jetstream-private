# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("2f5fe00a3b248ed7bb4083ca4f481b7011f89f73" "3cdcbec4a0ed06dd973293ee30d46eb1389dc026" "d25f7e97543fe8985d2bbe94db38a243003e424c" "0312c995f11448d7b35b21403bccec3a173d2236" "dd66fa1af0335618d1333e660b12f379979cfc96")
CROS_WORKON_TREE=("6a5f2baed410d908b9265f0c7d923f6f4cb6576e" "13203b2d164db585dcde7ea4a9cda9b37bdc4073" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "fa796349a81635e61a5097566ef240d66b8d116d" "7c4ad8781600df4d62e13d4efc8316402f001ba6")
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
