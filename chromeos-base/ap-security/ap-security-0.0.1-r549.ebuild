# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("a7d80037cc77b01101417bbed3d183be4f1be4c1" "19df9376c0d68058fa02f1b5db0b74cff0a0f1a8" "d25f7e97543fe8985d2bbe94db38a243003e424c" "dc69a611acb6f470ea42dec8e26ce6f9f817931f" "0517170c096ecb0d3a978fa6e9c0d105b2144de5")
CROS_WORKON_TREE=("f1510acb9f2695c122626eb138e0b27b4c81b9c8" "db90114a9aff8f52f1611ea3678070a2bd36e419" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "fa3867497bda1bf4b2927b9c76618788fb0428f4" "3b13940e3cb0be77850673cfcb0e14c95f0ecbcc")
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
