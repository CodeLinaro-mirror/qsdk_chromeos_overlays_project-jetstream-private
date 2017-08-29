# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ba60746eadabefe18c9e257d2e4cded3241c77fc" "973b9d710ff5e224f0583c4f96b8b5609ba80d40" "d25f7e97543fe8985d2bbe94db38a243003e424c" "ead7af479c41bc9961f7e5023c654c10aac1bafa" "b0e3805be06c64585e565078dca8ec70e16378fd")
CROS_WORKON_TREE=("4c85bd3cadfc27b152723f64bc4a0c92166807f2" "ca218ffc05f14b417cdb7dfc932e664cd8d6ac09" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "e48bea19db4dd7451e3525810e68aa17cd25a410" "4076864b31a50eb75d3d1effa5dc3ce64a5d89c9")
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
