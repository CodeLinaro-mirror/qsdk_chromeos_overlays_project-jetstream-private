# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("4d72604c6f0fe0cf80441bfa721ddc9cb7055dd0" "3723aa42d4b156fbc21f8128f861d0289feb5be1")
CROS_WORKON_TREE=("5ccf1038d4a63830da11172b394c3bc677fea5ac" "6643b22a048033e9de5b29ab39f352fe74ec85fe")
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
