# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("b61618a6899b369c5c2836ff06d63d172512d819" "bc2dac3ae9b841020bf68037e33df78c291d81f7" "d25f7e97543fe8985d2bbe94db38a243003e424c" "4e7f9cf6b0bc77150e78f03eeacbca8431d46afe" "91bc5a6c82b405e8dd91eaa2ae81dbf79e9c34f2")
CROS_WORKON_TREE=("e39424cc446923f01c811b1ed9c4b7f4673ae1e9" "fd56124c6767e158a1f8592e1b5ae60f8f26d6f8" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "769515efcb2575fad75805177c6e9da2bae2c0b8" "9b09a7e0e6b3265170699a0398f38a0b5816f593")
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
