# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ce1b8282f228aa07ec8b67ab056f4c4c2b2c86ea" "2c6283c2dcd273ea75600534e768cf63e35f67e4" "d25f7e97543fe8985d2bbe94db38a243003e424c" "c3ad6a669f4a7ee13a5e08363675f6cf143cd3c8" "348b154283d491c7d87a71133a8cbc02a800a017")
CROS_WORKON_TREE=("1455a840b847da76e1dc3df4cb88ecec85a8b3cc" "92d1a6cc8629d1e91e49667154cc3169a3478054" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "cbe8f0b72847a814a750899e1f03f7e27a178788" "31eaeb75359298f019cdf110b52b114881c165e1")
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
