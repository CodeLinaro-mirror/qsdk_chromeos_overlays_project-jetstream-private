# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("f8cffd95ee39146657caaa6b33eaa4219f90993d" "8f263d2a3357a2a71c190fe2b384deb2b0ffcd86" "d25f7e97543fe8985d2bbe94db38a243003e424c" "e9af5494fe0343745bd15dd85be7076963c5f3cb" "89c197987a0a1a3e1cc6ffe6b063e8f5cd21f861")
CROS_WORKON_TREE=("9a4bfb0ff1f64e428875039a41069206ab5a5f1a" "e06be4780ef2c3345327f2992f9e2834325e69bc" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "3bb16c53d2a14124d18452a91b681da587b80153" "e97808f39378f1af45f0d3d68ac5cb0f8643fc20")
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
