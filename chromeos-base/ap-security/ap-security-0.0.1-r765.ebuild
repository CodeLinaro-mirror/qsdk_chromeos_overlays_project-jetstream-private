# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("088ec334a9b2f991668952fc4b92696863d7f90e" "8f54ce7c8cd6f697340204e6c16a39f24e250df1" "d25f7e97543fe8985d2bbe94db38a243003e424c" "b9cb5f55b9507736b018069aee29ed8a10328582" "5130254078013b427a7aef6033db81619f3cbca4")
CROS_WORKON_TREE=("bd7cf4b0fe657fbca10045c6aadc9d4c54e06347" "af2a213a2a96d94b8ee78864c7d56a9993dbf7ea" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "e9bec93d6ee8e30cc5442a380e6bb77eebab8453" "badc246967be1683ca9fc5d627efd2cd8213e08b")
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
