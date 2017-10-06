# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("a2287223db089c6fac2be9aad20a40dc231ef397" "ff4286189cfef61c8f4cc18d3b0ba8da00f4cae6" "d25f7e97543fe8985d2bbe94db38a243003e424c" "f1ff5385ad7cf113b7a143931ef1ca03db08c116" "43d9e0c8cc3b2c5f3cf7ebbc144f9a8ac2d44a5b")
CROS_WORKON_TREE=("ef2588685ca7540d892b3c0cc198297a2e72d90f" "b05826be212fc502d71fdfbaf534b7ad74449d8f" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "0f4c7801682cb48872eef130741c7c25531c250c" "29abda7389aef7eaa1f2c807f7c2fab7ef9c1f47")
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
