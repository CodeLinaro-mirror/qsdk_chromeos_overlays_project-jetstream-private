# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("37514b0ef7aa96c11820dbb08b1d7ba6e9649439" "3593635ff553ac79dc33ea2e98e86aca99bd4415" "d25f7e97543fe8985d2bbe94db38a243003e424c" "d648e2a13c1a8c5ee52c56bb4698a2ffd02ac10a" "175f03f5a21deebda2984e057ad6200c875a98f2")
CROS_WORKON_TREE=("cb11e1f921c3b1eac0d1fff3be86d5cdc0273427" "fe25a04913de8d9d8f3d834b34004d05c4332c9c" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "4e9be3fb2e5761c2ea125be8a3749bac39c26dc3" "df5201a01b6536aeaf03a328b5197716bca2d49b")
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
