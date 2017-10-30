# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("4aca7d605cb7693f0abcdbee4716e8523a467dc2" "93ed3217856bea9c5f3ac0a463dd5e8633644643" "d25f7e97543fe8985d2bbe94db38a243003e424c" "016c345344abea8ad435af1bf937b7bd4df6ab1f" "260e91d98c542857cff87b62c1dd529406bb2145")
CROS_WORKON_TREE=("d17fd97f714fa4ab74b4b602eb6b753f1822762c" "9d4bf3da5686bbac0b0cad971d6cd9a229c940b0" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "c66e2e9de4d22c8f8e763641689eac3eaca82556" "706c0b13533d73b85242fa0e7c01e29c612ab437")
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
