# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("334bd4995057cee1a7eb204c57a500219599cb9c" "0d32d2bb07f641c37349c1d2a7abb9ba1baf1e41" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "da59b94bdb8aa17d1ba5564e468a14fd0f8859a1" "dbc66b670ef548d392b6c4610195790a38f30545")
CROS_WORKON_TREE=("d0b3e6015926c1e1d381d76e30f79cfb902a0800" "53ea8de5e85683bb6b5f6d12a8c909c4b8178fd9" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "a7838a985e1f73b33509cb2f18269ce007458de0" "6bd2370f508246e09bc194a41d4e51362bc9ed62")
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
