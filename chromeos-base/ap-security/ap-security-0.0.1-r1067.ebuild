# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("5f147ea1bcc7f001d4e385c196e81236492da291" "da0bd7b2dca3f98abacec3177dacd1ae8019a357" "f958ec42ec0b48d867a0b710e7abab809bbd8f90" "4b2739d94ba8a1c1147ac4c0e858b76fce2bca70" "99d160c6e03b209d3ae5ec51172040aa101f70c5")
CROS_WORKON_TREE=("815dc2db144da7d69355cef6011f8ae3a5ed72f8" "46f2209a8997eca043dc495038dc04f94cf2f3e2" "d4e727df87acec3fe30fd218460a90c83c454f73" "9461cd75181ac1dd25c151f2e43fe80fa4034d14" "1bb6f7220a8eee1d4ff8fbd262182ec57a4f6085")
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
