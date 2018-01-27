# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("1593f1abca9f3c27dfa40b7e6978b79778fb2592" "75dbfb51c5062f79dc4f7dddf80abe3ae8db8660" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "da59b94bdb8aa17d1ba5564e468a14fd0f8859a1" "e14d3d9e8a67841c280744466daa8cfedac4c3ad")
CROS_WORKON_TREE=("b98de591f6bc9ce6d35b6d9fd303f935ddca1aab" "5988ce0125eb546234b42aeacfa1d49aa23798e1" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "a7838a985e1f73b33509cb2f18269ce007458de0" "8fbc0d614fd03710e324886bc3cb27957cccb6cd")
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
