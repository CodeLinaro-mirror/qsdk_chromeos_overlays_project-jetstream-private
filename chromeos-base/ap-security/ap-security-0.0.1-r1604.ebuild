# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("fc160427adb26f611c444f0b510a93ca9602aa2e" "dc6d5eec00f4268e9f41b35bd96253cfee476a38" "d2a691e49e1c71bf41b33d0eb41749de79a4c398" "9a7cf90299a9de884994161cc33812d9ca907cf1" "442595c98b3f17a9512a9ca2f0d2010527c1708d")
CROS_WORKON_TREE=("f76158d0e16c8033308464a79a91fc0165d07fc8" "c47ce17035d4c2a68c232d10aaa4bd0e6456e2e9" "1e6cccd292af01532cb61289bb3704c1d710e07a" "e87f6013d15c976fd134eabf013ccb7c9ccc2002" "44c2745e7e70b63fac8f9d3e8791b23125bc2ee3" "1bc9a96a19c14d63cf563f4404479e0f24c3cc12")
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
