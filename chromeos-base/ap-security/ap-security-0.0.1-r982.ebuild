# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("4b4ebb340eaef2242bac1646208e49234757d9b6" "33c42a228b04e84177e90fdf9695eb6c177b814b" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "a70db7bc7b192a2b6e3f68bbfaaf79fb2f06becb" "e8b24122f5125bd608db312bf73e1239bfd8188a")
CROS_WORKON_TREE=("876e97cfa9a02ec6483065f27e7d88797d60c641" "2b2f7a1ae7afe072bd58134d4279926cbe1e21f1" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "2bed21d53995eaf902ecd6b5bd6041b1d1aaf2ae" "c82e73e431b02b77c6d1e87357d21cb49bc99cb7")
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
