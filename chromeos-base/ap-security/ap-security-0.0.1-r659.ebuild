# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("37514b0ef7aa96c11820dbb08b1d7ba6e9649439" "31300354302a0ce20b2e670da5e534fff95e5ebe" "d25f7e97543fe8985d2bbe94db38a243003e424c" "9addeb48f0bc0ebc225c2e67cca5999e0d96b329" "699e63c540ae4191d4397ccb76f202a4f1df17a3")
CROS_WORKON_TREE=("cb11e1f921c3b1eac0d1fff3be86d5cdc0273427" "9db23a42be765e97bade9165f5fdd27d221cbce4" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "6a00dddee000e8d07ea7ff177ba81f1d38840cd9" "9b108a92bfc082ccfcdd57ad8e66edaa2f86c222")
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
