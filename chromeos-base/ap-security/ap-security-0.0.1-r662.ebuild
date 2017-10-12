# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("a3decac84bbda00c3ec9339c9da7022087a69ad1" "31300354302a0ce20b2e670da5e534fff95e5ebe" "d25f7e97543fe8985d2bbe94db38a243003e424c" "9addeb48f0bc0ebc225c2e67cca5999e0d96b329" "58785efda46b6cebbb76b0f877228aa361a66f2e")
CROS_WORKON_TREE=("b97cf272d9b0106b9ce91bd4fdecb7d2119d8f02" "9db23a42be765e97bade9165f5fdd27d221cbce4" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "6a00dddee000e8d07ea7ff177ba81f1d38840cd9" "bd165c4ad348cab6296c8883cff51d13d77266ae")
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
