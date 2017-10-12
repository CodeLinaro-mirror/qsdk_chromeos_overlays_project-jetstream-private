# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("e0670754d32f9709cccdeefe81bbfee4a93bf7c9" "26be2832af4bb0f10b11a72b164737f1b7913809" "d25f7e97543fe8985d2bbe94db38a243003e424c" "bf2ab7af404bdd69fa41a4486f77c945c50dfb5c" "06d43e68063b362df4e6336c10e859863e59b2b0")
CROS_WORKON_TREE=("0de029f3216c0c3a03bba02eabfa2fe226cbd23e" "072cc5b874f40c1551afbb28cf8979591c0dfa7a" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "fd56bc87b9c692eb82543b567ad8b3b940a6c842" "499471bed45438c727784278e7211a8703d2d3f4")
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
