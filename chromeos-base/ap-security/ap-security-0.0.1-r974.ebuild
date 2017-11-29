# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("32fe60d364dfeba63e6ce81f3223a27f4e0b6a82" "1dddae972c96f69e8487890c491a654d5c1be418" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "a70db7bc7b192a2b6e3f68bbfaaf79fb2f06becb" "32005348a6aa9f462b1232285395adecaca5f6e7")
CROS_WORKON_TREE=("f47d5dd96c8d396e7c450d5e8973acd8cc16c102" "d339cd7fc48f7195d1772beb09bf7ecd83fcdd78" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "2bed21d53995eaf902ecd6b5bd6041b1d1aaf2ae" "a2378f002368150b510bbe6add6e45a5e6607836")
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
	chromeos-base/webserver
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
