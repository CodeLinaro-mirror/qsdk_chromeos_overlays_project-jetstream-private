# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("09ff35bf0115fd53b6b0ac834dd724bd0ccca3dd" "c8a98abd3119a9b9e1d9cd180f4dff972aa99b63" "5ea60c7133c6420e0e02e444deff87ab1c00c295" "fff5b3596c14fc15bc1e71cf1706ee1f3f414599" "b47dfbfc5bb2952ec60e68c858582c0e77377420")
CROS_WORKON_TREE=("4339564d7670b48f93256d3a28a1e4bcb2d4317b" "c47ce17035d4c2a68c232d10aaa4bd0e6456e2e9" "396e70dfef639dd4259dcf1b366e6acae305e1b7" "ede9a812ba3421b9f852fad4e194d42f51b9f640" "ad488d2451073cdef3c7b36fb2773f68de1073ab" "340529f13795bcbccd02a83412d9b0c65d5424e0")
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
# TODO(crbug.com/809389): Avoid directly including headers from other packages.
CROS_WORKON_SUBTREE=(
	"common-mk buffet"
	""
	""
	""
	""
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
