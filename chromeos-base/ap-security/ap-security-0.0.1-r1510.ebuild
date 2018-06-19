# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("b641b43656faf2e3f236b4ccfb1c5a4c37f502fd" "11639c8c490776fecea7edc1bb00986a0d4e6752" "5ea60c7133c6420e0e02e444deff87ab1c00c295" "fff5b3596c14fc15bc1e71cf1706ee1f3f414599" "b47dfbfc5bb2952ec60e68c858582c0e77377420")
CROS_WORKON_TREE=("490ca454234851e3d93af0e5b95c6ca36400a09f" "c47ce17035d4c2a68c232d10aaa4bd0e6456e2e9" "bee68ba1d795e7b563fb1357008090f7b2b1f44c" "ede9a812ba3421b9f852fad4e194d42f51b9f640" "ad488d2451073cdef3c7b36fb2773f68de1073ab" "340529f13795bcbccd02a83412d9b0c65d5424e0")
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
