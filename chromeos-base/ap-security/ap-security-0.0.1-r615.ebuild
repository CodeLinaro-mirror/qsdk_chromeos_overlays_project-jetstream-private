# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("7dafc3f4cd6d8a2e67c09a4fad9727c340ad7935" "7d819ea0bf34e9dc79805536ba8c68cf838bf6d6" "d25f7e97543fe8985d2bbe94db38a243003e424c" "acbb7339286d61ad6276e298d76170defd087c83" "4ec8066cd2055327ac37d9944ffcb6ffa9e22a67")
CROS_WORKON_TREE=("311f7e20912939cbc5c06c36120d45d254068b2a" "7dffa2d1929a18cc01fc981dd92cd75b09ff7492" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "4ed9f36a0fc78e6494c2b469443e743724a58333" "2a05b5ac093e4bf5c7d36cfd9fd0c1c9c30f1795")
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
