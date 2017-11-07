# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("334454ec868fa8f1a349bb3a049ba7d3e58f27fd" "ef7453762732bbd8fbb734b290506fa0f186fdea" "d25f7e97543fe8985d2bbe94db38a243003e424c" "e390c799e107ba2978aab0d4b73ad38b4eff592c" "ce1812e29dc1300de1ad2edc61300d4c2374c39f")
CROS_WORKON_TREE=("d1c25bed10581b038d50d5ecb9f18e130d342d95" "659a4ab30853b8c9c054096fec38bcd89c837143" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "6cbd37914d3e55e351ad064269be655e8acb5fc1" "eb84d691025066e85925219dfd4eb0780e9b6eae")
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
