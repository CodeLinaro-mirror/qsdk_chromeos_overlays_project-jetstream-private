# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("6f40928a0b2ee41b28b6417c4646bee4eedd480c" "af568983b303dbbba251e8e4b1402270cca0d0a6" "d25f7e97543fe8985d2bbe94db38a243003e424c" "ead7af479c41bc9961f7e5023c654c10aac1bafa" "f09f59d9a6aac9581a25a363855044200eb28a7c")
CROS_WORKON_TREE=("6eeea9c768ce8b5fed74856c067925e6fad5efba" "b26acfbc3aa9eebe2f3c65ba4045c81b6b5fbf7c" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "e48bea19db4dd7451e3525810e68aa17cd25a410" "4a811b4ef9dae442b06154280d48eeb6f2d2cbff")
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
