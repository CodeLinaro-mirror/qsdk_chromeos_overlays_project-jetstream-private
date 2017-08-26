# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("6f40928a0b2ee41b28b6417c4646bee4eedd480c" "72b8ff2b27fd176a52db8177ebae20715f0210d7" "d25f7e97543fe8985d2bbe94db38a243003e424c" "ead7af479c41bc9961f7e5023c654c10aac1bafa" "42c3fe1e2fa83ef538ed99c238f4cda59a650133")
CROS_WORKON_TREE=("6eeea9c768ce8b5fed74856c067925e6fad5efba" "2af8b44d58451634869bdced5810bfa90902e59b" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "e48bea19db4dd7451e3525810e68aa17cd25a410" "638dbfaac303544b3b0d0cd94b93ed0038fb66cd")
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
