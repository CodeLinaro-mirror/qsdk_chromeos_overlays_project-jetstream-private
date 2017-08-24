# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("4d838535a7f430a85a8547c405075b7e672367fd" "f8fc6efef7c9200a1431dcb8a51eeaa6d4029f3b" "d25f7e97543fe8985d2bbe94db38a243003e424c" "a2a04e8b51ce707e5b63a580464db685ab36e613" "02de0409d60cfd7740397b8df390de1303719113")
CROS_WORKON_TREE=("5bb27b92aed676c6a103e3ab5c72e854f69ceb0c" "c06f562ac3656cc9147abecd1f7acf90794ff032" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "0bb9ba984f2f2436189efb39e2b922893eb2abac" "29c3d365b1cf4b940b134877f1b1cd25dd82ee14")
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
