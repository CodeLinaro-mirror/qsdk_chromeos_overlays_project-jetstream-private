# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("7dafc3f4cd6d8a2e67c09a4fad9727c340ad7935" "ad3104858c89cfedef4549ce12a73108a4964d86" "d25f7e97543fe8985d2bbe94db38a243003e424c" "41a0ee089f1f6bd72595c2b74c834e10e5fc6de9" "9f88fb5cfb20e68522d7e3f2d7eca1c0c6f87dc1")
CROS_WORKON_TREE=("311f7e20912939cbc5c06c36120d45d254068b2a" "5e42a79853b918e0aad22bd2b901b8fb8b069f2e" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "ad70721ff9f2545e6f6dbba052c771f5ae31bcb9" "3d62cb8953cf6a2d3042ce63e39b36e90292d6f3")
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
