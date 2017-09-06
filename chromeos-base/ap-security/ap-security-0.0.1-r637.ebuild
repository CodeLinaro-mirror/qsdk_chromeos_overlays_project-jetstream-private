# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("3126664e62c29c8fe382c83a0dab27df519d8b0d" "55706b29b2b2a57cc6cf05f63c37d501c08a8461" "d25f7e97543fe8985d2bbe94db38a243003e424c" "72cbd38a12c33112ad7a2a81111eae89ef5d6afb" "1603eb3676931e0b3a4de14a8de356d8708b376c")
CROS_WORKON_TREE=("02b91b3378fe5e7d2d0c66d46acdd9b85b984eb4" "b18cc40deb15101df7b9b51881b413de0d698fec" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "72f2cd6628e0030bb8228f10576276c4fe028184" "205ae6397f0197ec2a143a86cb7154268fdc6a1d")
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
