# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("7a1b9d656e045c09fe0859691635eb4cf7835b7d" "be7a0f504c66e9e4a0c17f67fa5aa3e023d9428f" "d25f7e97543fe8985d2bbe94db38a243003e424c" "6047f1d30c3c4d3a74e2ad1f9c8f514a6034df75" "d93c54d81ef64be308cdc1fbb9dc236ba7d91ee0")
CROS_WORKON_TREE=("03ad62ab1931b482ed900640ada084ef5ad49736" "ea4a293b240796eeff73f1714b6dba8b693ab657" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "392f50390f855cc9dcc88925f1a87e22b5c428ec" "163bf1880fe3298c7ee34e468930b8d3cc754355")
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
