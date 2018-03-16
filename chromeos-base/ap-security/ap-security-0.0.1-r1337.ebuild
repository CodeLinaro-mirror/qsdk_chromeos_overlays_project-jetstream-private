# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("b56b934f2ceb0c779b77138f06e5b46fd026ca3e" "d30f851f065399d07c15fd79a0ae1198e31f1dfc" "9d9dd78dea7b0a62689baf2859e133320bcfcd1f" "d70e677fdb8bc08ad6df3c3be47f02ead9bcabbc" "e7f2bc12f2daa2c0c45aaaf66a9913bee6207bce")
CROS_WORKON_TREE=("903136741a0802ef6d2c7cf4820a19218646f7ec" "0189c3d12577d8cc2dae54c2d254ed77f4d36b66" "d373fdd5309368b60baf8abba5337fb5bf6d32f7" "22f4795e7daa0fb6038bbd946fac4c7da0fd5b77" "12c8ec75d43a793e166859a0830c776f2e3ca085" "abb35410a0cfc3bd03dea5c87da52c1c2874904d")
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
