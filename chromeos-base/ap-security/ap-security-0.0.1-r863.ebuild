# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("fdae449fc3ce29cbf7e29e3749fcf44602d60bd6" "5341432389198f6b789cec03e435062df24da8fe" "d25f7e97543fe8985d2bbe94db38a243003e424c" "e8d2e68175e6ce475d83676a96c4927c0ba2fd06" "6b4c4329be6edbe2c58482fde2c5972975c5f71c")
CROS_WORKON_TREE=("c69ab9215a768a9878633580244a5f0a0d19dab4" "31ba1b9e9e37e4807620aee20e6ee05dc8f24922" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "035f25cdf6dffcd45f9631ae8b4db7047029d89c" "2bcf619a2274b7c332cfa36cda1cb6020b95b574")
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
