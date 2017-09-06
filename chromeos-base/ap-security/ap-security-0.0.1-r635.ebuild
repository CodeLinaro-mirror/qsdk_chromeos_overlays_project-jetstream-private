# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("1644ba1ae628c5d11d1c38aff204ec5ee17a8fc4" "f240d295bba0b9983712693d2ac46a0f0dfd9de1" "d25f7e97543fe8985d2bbe94db38a243003e424c" "22a6fda0a15511a70e3db53ea925675428b88dd1" "1603eb3676931e0b3a4de14a8de356d8708b376c")
CROS_WORKON_TREE=("30ad12e6e303df8b140d36c89bddfcadde52bfe2" "168886b5ac2a83b3617d9e0dcd57e28240330313" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "6a3a64711dd888839def9c7497b345cf24277d97" "205ae6397f0197ec2a143a86cb7154268fdc6a1d")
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
