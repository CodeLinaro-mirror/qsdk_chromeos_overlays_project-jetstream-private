# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("574c178c4be57d61a1afea67ca98e6836b935493" "595fa6187a4bc5693c3de8f27cb2f49ea3da7c6b" "d25f7e97543fe8985d2bbe94db38a243003e424c" "bf2ab7af404bdd69fa41a4486f77c945c50dfb5c" "e4142ecde995cb7a6d00944d9045c7db07c0c4d5")
CROS_WORKON_TREE=("ee24ff00a5af44345c434d43ed19957a4a3c30d7" "67e71e404a9cbc45d40f4eac789dfa177a11dfa5" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "fd56bc87b9c692eb82543b567ad8b3b940a6c842" "fb5f25bb4cc917c519b11e1bf725f8078ba34149")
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
