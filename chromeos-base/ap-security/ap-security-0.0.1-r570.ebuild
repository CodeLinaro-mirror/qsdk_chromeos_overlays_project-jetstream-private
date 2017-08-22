# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("d60a865bd6890db861ffd8811e4bd15dc03abeff" "51ca27c1f18f485344b6d0b2168dc7046edd576b" "d25f7e97543fe8985d2bbe94db38a243003e424c" "a2a04e8b51ce707e5b63a580464db685ab36e613" "55a5ef865c0d2dfb50dbda20d4d02cab765e280a")
CROS_WORKON_TREE=("b0eec29b9c8fd4cf50fb21c3974af58e1e969dec" "79c0b7401044f83ef89123abbe4ec2d49fb879e2" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "0bb9ba984f2f2436189efb39e2b922893eb2abac" "f722c6e87aeaf7dfb7713c340672b524b8773c27")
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
