# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("4ca68d798b930427f5c050f71ea0150deb703998" "58883459ffbbf16927a5e8fe367330fca3999b2f" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "345464fea2c7f77729c8a599600d7e468263b9c6" "0f13a133a56a13e34df0cc6e45055b7ae3c7241e")
CROS_WORKON_TREE=("795241345fbd5f70dfa3ee9d86d7fcbed9355e8a" "e6a0d1f5c138eeca76a6ae3fb1c1c0d62078bf43" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "dabb1f4351965056e15ad7780bc5d13f51070441" "c223f0fe988e0afa74b6b344dea5db7df65530e4")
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
