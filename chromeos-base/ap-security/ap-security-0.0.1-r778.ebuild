# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("a921783e6b6dfc077ce3b3aba759d061c8c3bf9d" "7297921f852d04928cce8cebc9aed910b21bee63" "d25f7e97543fe8985d2bbe94db38a243003e424c" "bf2ab7af404bdd69fa41a4486f77c945c50dfb5c" "28eccb2c57adb615663ed2ce5b6d590dab01d3c3")
CROS_WORKON_TREE=("76f5ae7de4ecee24159a90012825b6d82b42db39" "b6cabd06e834e8d460a1d784b3a41187a294abf5" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "fd56bc87b9c692eb82543b567ad8b3b940a6c842" "24fabecd111a77098baac5536e4382aae91e2c3d")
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
