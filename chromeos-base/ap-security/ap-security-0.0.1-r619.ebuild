# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("b9e38ebab242df98474f0b1afc13f52726f93d26" "ed56c09ffe95a487a1962fbabd5d2b8f5e8a54e8" "d25f7e97543fe8985d2bbe94db38a243003e424c" "41a0ee089f1f6bd72595c2b74c834e10e5fc6de9" "a22646c0f90a4a933a2118e9ddb67aa15f900bd7")
CROS_WORKON_TREE=("9381542076c052c4a449134b8b2f6b3a2adb6c70" "8dd191c980b7518807549fd7234021ebc0bb54e8" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "ad70721ff9f2545e6f6dbba052c771f5ae31bcb9" "6a9199c5f1ef97d4c8b8ddf9610ec9eff89b21ce")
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
