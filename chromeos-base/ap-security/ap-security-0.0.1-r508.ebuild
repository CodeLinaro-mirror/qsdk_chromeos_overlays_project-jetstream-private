# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("6789d660471dc274a5d2f3007a9cc5fe2300f31c" "4295870ccd06d675555ce8f5b1e67f94138d3f94" "d25f7e97543fe8985d2bbe94db38a243003e424c" "dc69a611acb6f470ea42dec8e26ce6f9f817931f" "bdbf1d65f8a51828010f969d0fb5e473a01109c0")
CROS_WORKON_TREE=("8a68e12f753264434ce38dd6a64d17658d46b6f2" "bac3ac76168ad529999b149996b0a60eb02b89fe" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "fa3867497bda1bf4b2927b9c76618788fb0428f4" "f85d613c6518d8f22f0e1a8981e9d4bd6cadd889")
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
