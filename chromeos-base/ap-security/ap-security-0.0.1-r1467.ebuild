# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("9dc14d08658c0be36ddec29838d141393466fbf9" "0b4b18e8ed55056c2105e5916da3e991bb1b2ade" "5ea60c7133c6420e0e02e444deff87ab1c00c295" "1e09b1b8c2708e92139fcb704aa93aac11fdc5e6" "0a1f4514d59c3e29616765e58348741baa6cdbcf")
CROS_WORKON_TREE=("32c5802f3fce5f474cfae5f70fb058b1df68675f" "c47ce17035d4c2a68c232d10aaa4bd0e6456e2e9" "426e0f5a473ed680e6dcd83ce3d9ffcea1c164d5" "ede9a812ba3421b9f852fad4e194d42f51b9f640" "bed025799dd77f822ec92a000df59cc0f8a3662f" "329f1b784ae3d6e922aabe29eabdf5252d87e3a2")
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
