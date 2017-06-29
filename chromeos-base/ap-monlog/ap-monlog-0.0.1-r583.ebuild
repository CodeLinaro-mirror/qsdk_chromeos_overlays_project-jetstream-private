# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("528a727463a60a7425601c3662245fb2e1cc2ca2" "5f97c27c433a17506d870dcd4dd5394613301f6f")
CROS_WORKON_TREE=("cf1454e89c9826a117c33157e34cd07e04f40850" "8d999b01f007c981834c1cd2d925df4aa98174c4")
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
