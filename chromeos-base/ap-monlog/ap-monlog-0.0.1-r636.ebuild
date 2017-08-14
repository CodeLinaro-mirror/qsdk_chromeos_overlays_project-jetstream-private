# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("bdb2e188591e3ebc605fb1904e972e8426db1383" "801a2720fa0f81363b26ae22a52f70f35a618170")
CROS_WORKON_TREE=("8a67ebf1ebdbf334d0a58bde4213603a748e4571" "9cd8abef9c59ef3e16896fffdd2f1b1286e1952b")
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
