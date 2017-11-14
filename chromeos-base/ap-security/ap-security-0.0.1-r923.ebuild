# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("aae4ab6ef8ff8cf231b9341b2795374bd778bfa5" "1c41f41ca7e7b10c16bcf88ce9c14856146a1e36" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "f8b66d57911704136d476f4ab022b10e85215a53" "74d64eefcb95f61f2efd316b346c1f6b51207ac8")
CROS_WORKON_TREE=("2dc5129dec304b598a5abf76d16ee49d74f82099" "893c01496db5d47addd18014acee536097bdb2fb" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "cb9aac86493a4e79eb1a00f9f37a90c45527a5fa" "26131281505d944682cba5b49ed2b28d860f1049")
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
