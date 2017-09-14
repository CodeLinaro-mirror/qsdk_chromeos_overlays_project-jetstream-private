# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("8ef78de6b0835985320a6209c18d154ba29de7ef" "5c1ad925bfca04e5077be85442a2b39b86885b5b" "d25f7e97543fe8985d2bbe94db38a243003e424c" "c6a24801e974e3b747bf3ac58c1da7405078a66c" "f39f9290a15d9c265ffb311cf100599d88ef5e82")
CROS_WORKON_TREE=("0b555fb73ace3abbd5cd1dc88d52f970d3dd7f28" "05d64b8da7cb0162d71fe2f79b1621bd661aeaf2" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "ca4d35a82b823a65d2011cfa05b190b943e029a4" "ef9291caa1427b4da488d84af43f630218a5713f")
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
