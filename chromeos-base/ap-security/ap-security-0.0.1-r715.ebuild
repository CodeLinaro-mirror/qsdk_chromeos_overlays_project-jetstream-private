# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("a4492e97c4e757802af1bbbd3819aa7c4e5048d1" "1cdbb1f6c13cfea4e5f7de16f7d069a9624be4cf" "d25f7e97543fe8985d2bbe94db38a243003e424c" "cf6f1b130154ab3e19c671f90564167236c79c30" "ab0952031c26bc0cb67ea918204ce0a44e5e3a54")
CROS_WORKON_TREE=("02b131d42ee648f5bcfa21cf5c1a1ff3d08a769d" "7ce6090e73d229b71e83a33528381b5049fea669" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "9be686ac70e08b47f40b53491ab0fafd7e3d05a3" "10120dfc700c81d0f0f71287dcd159f47a5c24ff")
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
