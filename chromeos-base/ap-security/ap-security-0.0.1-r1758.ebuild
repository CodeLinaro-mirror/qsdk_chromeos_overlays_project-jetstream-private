# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("454ffd6a1dbe9453ae0bb195527c0c177de8f0f9" "b356874a3b4d9617866a95a0aaa8c2e600c2a53f" "0130073f5bd52a9661403b75df986f303847d1c6" "2079dc5941714d318acbfaf16a1e0088a48c9154" "9cb5647d2201aa47ebef1f2d9aae9d3aa5537c7f")
CROS_WORKON_TREE=("2f1d4740f7526c3ca07c57fafce24c403436c0ad" "9497e74352fff1e2b361dd89d743999dc8aec806" "feaa7fc65dae169bcfb4c88b17fc84c938fac944" "500b184b6ac04daa2b82ac6b85e873b1145a23ac" "5f6039630e4826d4cb0ab33160c81d12ee8d21ee" "b3ebf3a9e9e298ee8ef1c1244408464f04e0a744")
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
# TODO(crbug.com/809389): Avoid directly including headers from other packages.
CROS_WORKON_SUBTREE=(
	"common-mk buffet"
	""
	""
	""
	""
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
