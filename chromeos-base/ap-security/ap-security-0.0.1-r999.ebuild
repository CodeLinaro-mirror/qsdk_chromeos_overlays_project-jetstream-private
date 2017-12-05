# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("6415a4c2d4909019cdc5e5c770630af3ac5fe58c" "cac4ab397098d65af3d09c73981b7f2e61986efa" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "2a5098dc4fe247488db03a9a4a08d1e2e6d9c2ab" "651993ce6b0e8c693ff5ef2e26aa408b275e8549")
CROS_WORKON_TREE=("ad0e7bdf8234a88b44619f595b374a09c91f929a" "3ce62cd01cb8a13d55a0c168f7337b8fb524eef4" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "605991968362383219f7bbcaea0c721cbc18322a" "326d343b148e5ac67f4afddf2517e93181d89634")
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
