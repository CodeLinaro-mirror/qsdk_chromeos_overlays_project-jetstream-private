# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("10275962688a0e3f7c6dd4e9bcd2ccca657a715e" "6713c575db7c1c1ed2ef415504859215568443bf" "d25f7e97543fe8985d2bbe94db38a243003e424c" "ead7af479c41bc9961f7e5023c654c10aac1bafa" "9b597cbfb78b1e89316d4c08b389bb4cc914aead")
CROS_WORKON_TREE=("ef332f08ad853573cf6ba4a96130a2b9c48b82e0" "858121eb3f61b92c6b8a5eca34a367434a5fa433" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "e48bea19db4dd7451e3525810e68aa17cd25a410" "e906ff8361ed525d89330c47a8165a6a72fdfb7c")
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
