# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("edee02d9902731dbeac61c1c4fb8c677727fba78" "e7023f084dd3c26b71363057910c6d700aad97ac" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "1641d7dc55b0c7657a09b0f7b10acb90bf0a2b99" "e9fce655f5b2bc7c6a6295d7123114dccbeea536")
CROS_WORKON_TREE=("89b90b8594412132be35a624c193734456dc7bcd" "a99fa41bc9b6e451139e4771e7c929b5c2e56bed" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "4676debece7ded9d9c0465bd9daebb17c37ca598" "35e520198ce2cfa6bc386f3cd0f8834015579c3d")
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
