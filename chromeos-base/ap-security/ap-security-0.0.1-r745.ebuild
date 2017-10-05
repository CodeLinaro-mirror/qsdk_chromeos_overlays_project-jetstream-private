# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("f83778e89738bb03099816f5baa702fa28df31fc" "14d21b770bb0a268e0e052083af3b6b18f9e3682" "d25f7e97543fe8985d2bbe94db38a243003e424c" "71cde4b0d27ad076aee9e237f969de072dc05c2f" "43d9e0c8cc3b2c5f3cf7ebbc144f9a8ac2d44a5b")
CROS_WORKON_TREE=("0c9f7766135fe5c39edf5d571210314b1eb3d6cc" "395070e1c075abfb5574014e01f8805e733812f3" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "e5dcb0625986ae411ab5d8cc40b9c87e9b2ffdb9" "29abda7389aef7eaa1f2c807f7c2fab7ef9c1f47")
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
