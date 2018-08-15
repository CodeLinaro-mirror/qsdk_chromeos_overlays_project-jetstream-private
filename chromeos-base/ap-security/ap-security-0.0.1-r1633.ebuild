# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ddad9d0b8f0f0ab80b03c37b06b33efb67a78bc8" "a2a2e49c76416e9861a11ab524c3e8bda965509a" "d2a691e49e1c71bf41b33d0eb41749de79a4c398" "89935a8727c0e76f8dd18e496d9b5ec1e588d5cf" "de478f501e70ea582039241c24372c08db3b70e8")
CROS_WORKON_TREE=("45463f6780972e10b5979ed201843a5dd6e93b53" "b196282e72845edcfaacce5f5c599e12bf145cce" "fd3ab0f04b4a4f1e0ad8b09a979169654f7dcedd" "e87f6013d15c976fd134eabf013ccb7c9ccc2002" "b0cf8d4b136e57b4f28978f359bedcc93d99c552" "9c7e6ea1be56b48a26a54bfc06a4346330487bd9")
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
