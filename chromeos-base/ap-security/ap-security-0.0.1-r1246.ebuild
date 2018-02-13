# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("c0d68f9ec3374099fd309798e074abd79b5f22bb" "965ec99e4d6640d6dbf7ed43f0b6ead14d80c8cf" "9d9dd78dea7b0a62689baf2859e133320bcfcd1f" "2190549da7df51dc8da185bcbd6ae45b02dc6392" "8822ca564170559da4f7510b4247fee4119d05bd")
CROS_WORKON_TREE=("b1e216f2517699a2aa19cf8c077fcdfb858642fb" "b9a0ec816de25ce2f6530a2ae10300014ca7d303" "22f4795e7daa0fb6038bbd946fac4c7da0fd5b77" "434e70b7ef0340770bd91ac5de9ca37bda03420b" "479a2322c02e950d308cb47d626f52a562867e6f")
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
