# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("2598d9bf5954c861ca86e5159e87f8615b06f750" "ab18be8421f30ca90a117fc53a02e4216c0e5049" "d25f7e97543fe8985d2bbe94db38a243003e424c" "167bdac363675a1d6ad389c522db81d82cbab548" "5b7bc9fe7bf2e48de5b535fc2dc4b0af066d6aba")
CROS_WORKON_TREE=("e90bfdc977471ab152d1d82c994b50a8e7ba933b" "b99eabf8234995b0efc1386bb07521d479c980c8" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "398ac7ab3c4e6ac8e3087c75e6adf57bbfb88571" "1156b162f6a5a0eb59f109522480971671850568")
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
