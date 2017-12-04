# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("a36f25bbddc6b8ad7372fffca6ead2342e343b9d" "91c1c3abd90828ec55ca9bc9ca9feda76b6d6683" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "345464fea2c7f77729c8a599600d7e468263b9c6" "638079b9376b71f5a694972ad3df9fc23d89eb07")
CROS_WORKON_TREE=("ee7e94d6fc7e38d9e5ccc52f3e440085dbd803b3" "1b17c1deb6b0188abc7025ab4f2d8be152ab64cd" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "dabb1f4351965056e15ad7780bc5d13f51070441" "688b594b0df511fa299cecd49a5d67758a894fe3")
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
