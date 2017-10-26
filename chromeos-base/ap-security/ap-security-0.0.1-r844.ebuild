# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ae01678a644bc3921b3e3504517fa273ec64b2ab" "30c0f750942d6b5f77ad3cc0380531c10a767dbd" "d25f7e97543fe8985d2bbe94db38a243003e424c" "659f74ba8acac9d360dd9d7c9e452e22a5a80c8b" "ec0df33a0d08d1921df9c813cafcdd605abfcb64")
CROS_WORKON_TREE=("4434d7fd35e9e138d76ffc2f31a72b5fd87b0da5" "e5c6d459cf6df33632b7865ee70c2b9abf8ab067" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "fe25f51ebdba7cdf1231874e63f0b0e249b1b091" "84cdcc8c20d173a76870024ffb9b897345b4b8b7")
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
