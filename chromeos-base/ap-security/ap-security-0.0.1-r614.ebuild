# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("112cc7a84ec4e1540f62c700a48e9d971507cdbe" "7d819ea0bf34e9dc79805536ba8c68cf838bf6d6" "d25f7e97543fe8985d2bbe94db38a243003e424c" "acbb7339286d61ad6276e298d76170defd087c83" "1b13ab62219cb0e26ca6004234033cf8633be3b4")
CROS_WORKON_TREE=("7870c603dabac84f3ae026f510934e8feeb75f4e" "7dffa2d1929a18cc01fc981dd92cd75b09ff7492" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "4ed9f36a0fc78e6494c2b469443e743724a58333" "2822dc5b7fc51944fef60a229efc328e05b82c55")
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
