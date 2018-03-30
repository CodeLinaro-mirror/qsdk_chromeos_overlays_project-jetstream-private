# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("0bcd9fc0d5b839a367e5a94cae8f22d29fd100ce" "1b3d797b3f1d47cd6810546880a69ebbd93a42e6" "4fe4b63b05545d529b900660c25381fce9fb6abe" "d839b7b49c6dcd6e9a5e2fa863b3e29854acb57c" "e1242f672ebea7fdb3a13fe1c92f057f4b82443e")
CROS_WORKON_TREE=("002caee8ca3d7e4d62832d5d0af29f55128e4379" "cd5bf78687fb78ba3e7b3c591c8832645b9c387c" "1533122b0712c6eaa7f7cac747ac17df9d6eea5f" "a65a9aee1d1b98e687975fd2dcf1a8d7f2b47abd" "8f7c9d966cc83bca9534d64ff916668f7c0b5ffc" "4dd5da1841eb477666f58fc469ba1895335f9acc")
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
