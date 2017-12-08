# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ce2be650b503aeabf9b2ecab449a296b9cff3d0c" "39d9255ff0a216d060b3e2c226e070f2b3aa1c11" "c5b5dfe2686c06fe61c323002413b563f906d8b7" "605d9658a6e56e19d2d7f13057a14aa713f8c610" "51d2a652bf4b3867e80f959040415fdcf289fc07")
CROS_WORKON_TREE=("55e3b647a581d7be7119d29c920acfe5d0edea1f" "c6635be39ee85817b5b02c1ee1050353ccd6088c" "9d6d96884937edd4ffa63e4f0d40739c2d6a056c" "9d280ca5d31ac934ec010ec78cd49d9d32fecc05" "0d0292f0e8c2311c0aa1e5130951be8d84480eff")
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
