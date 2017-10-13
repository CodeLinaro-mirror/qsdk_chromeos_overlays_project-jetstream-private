# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("2b4dfe8675acf43dd3d9491e6d614408977577e3" "f4f8b57ecdacb61c50c5c73ba6d853d64d528713" "d25f7e97543fe8985d2bbe94db38a243003e424c" "e9af5494fe0343745bd15dd85be7076963c5f3cb" "9c10bdc8183fee43a3a2cd2e1064f70803d45780")
CROS_WORKON_TREE=("4b01316fb9ceb9f7fc86ad4042940622f83b522b" "851d12b22e89860a27166eb05ea8620b242ab831" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "3bb16c53d2a14124d18452a91b681da587b80153" "7dbf960c1334ccc4e847c1651c7a0254eb6d2a5f")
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
