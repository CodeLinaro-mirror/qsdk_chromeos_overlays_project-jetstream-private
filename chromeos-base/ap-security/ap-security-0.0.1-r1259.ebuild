# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("43728a93f6de137006c6b92fbb2a7cc4f353c9bf" "384c61db3ce368fac26c7b518df9481dc208c1bf" "9d9dd78dea7b0a62689baf2859e133320bcfcd1f" "9c83787162ef9d7b707f1a6bf652506534f5ac1b" "42e3ca2ef5d0e79974a9f50e650e9ed4a2c4180c")
CROS_WORKON_TREE=("b293542ae6b90276963f66a1a84980c04bebcd9c" "1aa1c1fa5d7750d4fade78d887a1e0812001b7ff" "22f4795e7daa0fb6038bbd946fac4c7da0fd5b77" "bcda22978ff83057c994778e4b369b388f2fecfd" "6681160ba200fde99afb91a23c5c9ca05f899e46")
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
	chromeos-base/webserver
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
