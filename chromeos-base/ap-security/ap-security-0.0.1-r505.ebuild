# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("66d20a01ce567d160f702e72c30e613ffd25fd7f" "a03f18982bff9cf9cbadfbc30e0b2f0c87044099" "d25f7e97543fe8985d2bbe94db38a243003e424c" "98f1a5c01869ee9d841e0dd402c02c009ce066e4" "92af3bf8a8918d876bedfc1dd2de9b59bb6a7bea")
CROS_WORKON_TREE=("6012c0d7787908be5bc2ce63832dba4a78e656e8" "a59ec875e4465b849c0374b54054c4ba8179168a" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "4863ae9d7bdab6eac82e60d89979918fb136ccdc" "473fca36b6181be2e35d761b95eb40f49e42b0cc")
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
