# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ea80e9e5f19e07da102cd1e91e6b8a12f40759ed" "9274f0f69d61232788067116348d417951e33462" "d25f7e97543fe8985d2bbe94db38a243003e424c" "a2a04e8b51ce707e5b63a580464db685ab36e613" "cc8c9db55dc78ce5486af1acbed865c4cf67d8d3")
CROS_WORKON_TREE=("4e1dc2f97e88ea98e181e532e7b5f3a6150ae91f" "45d05fd90e9e08772d7d4176ef3b482bc8e02940" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "0bb9ba984f2f2436189efb39e2b922893eb2abac" "6cf9f8e35f5fb7e127cc7d1d1ca4f6fe7bacd78d")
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
