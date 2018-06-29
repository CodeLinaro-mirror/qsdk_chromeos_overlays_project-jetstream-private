# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("9620530f05d56c5b8d69ed37b8ad03fbdf83112d" "3e63071fbdb2c2a27bc3f0317bfdaa45197bb486" "5ea60c7133c6420e0e02e444deff87ab1c00c295" "8d89327ed235fa6e0d34d68d35236ad536a6b57e" "08d61625e6cf29c40f2c4c11681a3530a6fb46e5")
CROS_WORKON_TREE=("17f4a6efa079886fb3e23fd256264f932d59721d" "c47ce17035d4c2a68c232d10aaa4bd0e6456e2e9" "729ff881b1bb61ebda05bc6ecd935d7d4fad30f4" "ede9a812ba3421b9f852fad4e194d42f51b9f640" "68a8268be8c4c324b6f440141d1abe6cf384f279" "3361e0cc2fe096ffff7c0bb435dd98519fdfc1b2")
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
