# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ed23f71c21cbe9bb01ee1418592b89ebbd55c208" "bfead6e4174827afd67d3a077e4d13d2a72c9a0f" "d25f7e97543fe8985d2bbe94db38a243003e424c" "d10cd1492f2ba48c8741b88dc346f9e77a3e99d4" "69d05043f35d5a49e56d206aaa6add49c108f1df")
CROS_WORKON_TREE=("95f22e0035bd53ce91e3fa572e5a877772e39bae" "917c11180b39a71e0b78faaeac07126defa24572" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "767af240a9a521cf55ed6e7a5df786d9b13442b4" "2d287b12ebe8912daa56aeeb5ce83abdf0692a4e")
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
