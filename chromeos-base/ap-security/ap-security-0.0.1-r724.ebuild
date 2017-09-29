# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("bd7b9f86e025017ce567061480c204ddebae1ca2" "22f1f8590a1aa0d010dc35d7946d6d4fde224f03" "d25f7e97543fe8985d2bbe94db38a243003e424c" "724fb8efe64b53acb0932af9aeda9fea9b7f477b" "cadd88d003815869b8a52c80b9ecf04028f7e807")
CROS_WORKON_TREE=("61cc389b5364935e3f625437e99f880784105878" "89f3971e39a943adc00c9befc14025c9dbdfadc6" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "f3b731ca37fc7da7170432c30b58cfad66890581" "f5ab9758deb6b56a1da871f8ac7a984c3329b1cb")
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
