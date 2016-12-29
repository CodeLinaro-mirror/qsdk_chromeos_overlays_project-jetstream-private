# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("3eed85255526dbcbf11289c682eac670c0edc4e1" "454619263bdce8de1ab1cf3cd9d17620a1ea4367")
CROS_WORKON_TREE=("cf314656586f11bad7be2cb1cec9d6662dba778e" "cfeb073aa4e59b53c9a1034dee462e3077d47786")
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform2"
	"platform/ap"
)
CROS_WORKON_PROJECT=(
	"chromiumos/platform2"
	"chromeos/ap"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform2"
	"${S}/platform/ap"
)

PLATFORM_SUBDIR="monlog"
DESCRIPTION="Jetstream Monlog Uploader Daemon"

inherit cros-workon platform user

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

RDEPEND="
	chromeos-base/ap-common
	chromeos-base/buffet
	chromeos-base/libbrillo
	chromeos-base/metrics
	dev-cpp/gflags
	dev-libs/protobuf
	"

DEPEND="
	${RDEPEND}
	dev-cpp/gtest
	"

src_unpack() {
	local s="${S}"
	platform_src_unpack
	S="${s}/platform/ap/monlog"
}

src_install() {
	dosbin "${OUT}"/ap-monlog

	insinto /etc/
	doins -r "${S}"/etc/*
}

src_test() {
	platform_test "run" "${OUT}/ap-monlog_unittest"
}

pkg_preinst() {
	enewuser ap-monlog
	enewgroup ap-monlog
}
