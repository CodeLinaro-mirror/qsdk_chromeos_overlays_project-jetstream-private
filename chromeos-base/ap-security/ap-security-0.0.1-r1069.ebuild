# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("54f07dbdd4ad2cfa2054c1bade78c8d5268ba1c9" "444a1ece78965cde6dc8b57446822e516698a0f6" "f958ec42ec0b48d867a0b710e7abab809bbd8f90" "4b2739d94ba8a1c1147ac4c0e858b76fce2bca70" "49a66da1093ef0c95f852eae8de136ad119d0e78")
CROS_WORKON_TREE=("7a4ea1a7dcbfa882697dbb3f03f744ca6b3266ed" "439a2e87f1bd7b7840c632ff3968796af12bd0fe" "d4e727df87acec3fe30fd218460a90c83c454f73" "9461cd75181ac1dd25c151f2e43fe80fa4034d14" "315253342b1c4e66c32a34d1dad460ca371abc75")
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
