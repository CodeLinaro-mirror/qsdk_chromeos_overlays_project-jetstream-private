# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("b98b357fd89d51a66b26cbaeba7a58b3ef6caa1f" "e9545296682f18c65f470e295f06ee1fa4a2d3b9" "d25f7e97543fe8985d2bbe94db38a243003e424c" "dc69a611acb6f470ea42dec8e26ce6f9f817931f" "ec25e56bde710332cd004cb7819f435a5ec9d4fa")
CROS_WORKON_TREE=("756fe01dc2b23dea3c7e3152d0ef3ba8172fd8f3" "ed4ad4bc3761d2d3245febb789151b803f5cbe2c" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "fa3867497bda1bf4b2927b9c76618788fb0428f4" "5ec78fbcfd7ee77d4e7ba91249b7694049415c85")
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
