# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("4bf3cb94eb034df913e15a1e2c60fca3866a795e" "2c3bd21669030cdc0c79808c6cd6b8624089c3d7" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "fc7214532815bda46eb8745a4eb840344c6f323c" "c33e82d4875d6465a3120e088a443df6e5c9534f")
CROS_WORKON_TREE=("03fc4dac982607a38824e812a24e0cb867d5c3de" "8a503e84bc6d997306fd1ca9240e3b5b2b08e7b9" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "d86e26f2fb03860c07e40656646b0bb5716f3b4e" "178e34b79a979c06aae643c1191c630d70899c69")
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
