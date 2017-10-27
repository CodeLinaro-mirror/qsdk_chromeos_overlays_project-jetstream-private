# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("5771b6c9a7afbeeb40ff363010ae7776ff880dc5" "93ed3217856bea9c5f3ac0a463dd5e8633644643" "d25f7e97543fe8985d2bbe94db38a243003e424c" "659f74ba8acac9d360dd9d7c9e452e22a5a80c8b" "bb60bbf476a9aa3c5007108ed4898c9c40a9a0b0")
CROS_WORKON_TREE=("44884f26a4422f809338a01fcd79b42bc77ffcd2" "9d4bf3da5686bbac0b0cad971d6cd9a229c940b0" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "fe25f51ebdba7cdf1231874e63f0b0e249b1b091" "23734055752f1c84e67f4704c99e6f5c682fbebe")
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
