# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("a59542ddfddbf5ff2934e8e40b4a6dc1ad0659c9" "7b72fdcae740e4c03b91a5d50147ceccc9b673d8" "d25f7e97543fe8985d2bbe94db38a243003e424c" "bf2ab7af404bdd69fa41a4486f77c945c50dfb5c" "aa63ee123a12d7f6bf52a352a5b6d067a76f413a")
CROS_WORKON_TREE=("b1bdb0c952f325d9663ef4d89fee3dae5a2d2656" "a0396c99debce1cb671fe1bafb8c108dcefc4ee2" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "fd56bc87b9c692eb82543b567ad8b3b940a6c842" "14b90ac2eba44f675835e2b23ed391f3b8e15000")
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
