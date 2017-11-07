# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("9783dde4a0d81aa9fdab7f6be3aff793ae469185" "d985b5e3e06b47ffb482972f68a9efdea6226add" "d25f7e97543fe8985d2bbe94db38a243003e424c" "e390c799e107ba2978aab0d4b73ad38b4eff592c" "ce1812e29dc1300de1ad2edc61300d4c2374c39f")
CROS_WORKON_TREE=("c7bd0d2ed679e2d5e421982f9841679d74fb5e7d" "4daa2205fa56e9ef2b136382cba1fa6b3c6a2a22" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "6cbd37914d3e55e351ad064269be655e8acb5fc1" "eb84d691025066e85925219dfd4eb0780e9b6eae")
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
