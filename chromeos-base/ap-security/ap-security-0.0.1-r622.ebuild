# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("ca6891e862f5caa2da4285d5fd9eeee71c9320b8" "ff75d3143db4fcfdf9a8cdd881e9b74eee41137d" "d25f7e97543fe8985d2bbe94db38a243003e424c" "41a0ee089f1f6bd72595c2b74c834e10e5fc6de9" "53dfd3b982eec974da73cc74b78b05d103d94d48")
CROS_WORKON_TREE=("b5c04a17425080517dd35510c629e3ec58eb4041" "a1c664ad3dc5a03821f518df194f2ca85d9c68e8" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "ad70721ff9f2545e6f6dbba052c771f5ae31bcb9" "89b183dd238c999d2c0ac8f46f7e490b4620c900")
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
