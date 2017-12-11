# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("0478c99d27c3cdbd6b7b810a093f0c0c21bfb825" "29f3f8d860f8d0fc7604cba689c45afe416322d4" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "605d9658a6e56e19d2d7f13057a14aa713f8c610" "d33a9cbd9c16de1f0b28cc0aaf499bb8929d5029")
CROS_WORKON_TREE=("866ccb9dfb65d0ee564d41495cc2bafc7c2e7a9b" "da1ffde1faa7331a2f8e02771b80e083dfc34eb5" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "9d280ca5d31ac934ec010ec78cd49d9d32fecc05" "d655c992c65befad4e226bc0cd1cb985a821f3e5")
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
