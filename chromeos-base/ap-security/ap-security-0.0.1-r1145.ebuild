# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("b30e3dd6f7da4c81cfaeb0cdaa61d40102ecc128" "604686967c28206b66fb7842a922346930a58f77" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "4f033dabb82cf91d2adcd5e3ae56e9f3aeabc55e" "88aa78506a4bd2c706275d753558d10b9ac3a676")
CROS_WORKON_TREE=("902f0c9519fb6722333e3f78b9df17d82791cf3f" "fff70467ac06632846107a7ed902f6974f327920" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "9ffe675a29fe501d0bb89b8b0c2c59ad6c34a5f6" "601ee4b9364a053c906e5859e8fa89dc26c0eb3f")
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
