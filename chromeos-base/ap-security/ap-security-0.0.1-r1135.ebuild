# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("8ebfe444367f28c925a0b18fdb7f18cdfc46821b" "be310144cc588e6327a1feb78049e94ba0f2f11a" "7dea61f4eb7ced2965e6101ff2efa4db419c2a91" "2c6995e3db01a72b644cdc1a86ca1e1ad4e415d3" "552d67efdc6389a0b1b761c2783a8a4743131062")
CROS_WORKON_TREE=("d882d401f9bbc84da1fe30968fda4b5ceb2a4515" "5fa9ab335eae13f4850c2b2335e235c3c3f29f2b" "7b520ef31ec9ed55e47f54481c4f64e59a4f5151" "2327d343d8c423515f0908411562f123955fe471" "d81f9909c70ef2580d0808f48ae3a343cfa45aba")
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
