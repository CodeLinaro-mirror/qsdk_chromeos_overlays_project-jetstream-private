# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("b57ab333a08e96c9a0b9e893c762656cd92da484" "b5505fc43f8916694c025584c4fc2fd3b0369712" "d25f7e97543fe8985d2bbe94db38a243003e424c" "b9ca89fb5edf5b1105491f7364834b703f2ff6db" "76d4b95a7617c51f39730f3a18e9bec9972669bd")
CROS_WORKON_TREE=("a5e2d873f8822d7712d791217e511e7f34abc9a1" "d2d7b163eef9982051648032de03fc21ca7725d7" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "e8dcd466b0d66bda869ae70024a4c64e3b4fa53c" "4f766a1c3f89c2c50270b1202f6d2acf0c86f3c7")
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
