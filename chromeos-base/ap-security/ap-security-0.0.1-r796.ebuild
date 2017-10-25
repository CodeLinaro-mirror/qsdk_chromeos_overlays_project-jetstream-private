# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("0210ec957eb354de503cf957619163fefe5cc7b9" "c6a32acf0e4f242999134e157c937b20a7671498" "d25f7e97543fe8985d2bbe94db38a243003e424c" "21e11c6e87ad530ef1746b28a59225579d1c7249" "7f0a449cba0fea4aa6ecec7792f1287823359e0f")
CROS_WORKON_TREE=("6a5f354dd70e8376144da5086d54064c78cda0bd" "e4de88e4b8f8081675ccffe079ad3873db6f9c39" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "ee54c68cad6528d072ec50a4aa36a9acc369a6e2" "6fe8754270d2e92b1be2f7c6138b845aeb3e0c71")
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
