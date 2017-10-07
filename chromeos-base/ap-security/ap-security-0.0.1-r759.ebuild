# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT=("de7aee4029c4ccdd4e8d768f3db7e79aa1ce7e41" "7a46047815d897861be8b0e59a65633b403bc555" "d25f7e97543fe8985d2bbe94db38a243003e424c" "f1ff5385ad7cf113b7a143931ef1ca03db08c116" "83a69da738e336d3ba988c7dd070c33dcffd59ce")
CROS_WORKON_TREE=("ef712b1d6983d2ab64bcdb320c55899f07764024" "263c3cc7e6e3f51956aff34c84c6f57dd74a7f5e" "bccf7b91b7f635814beb6c45f0a29abeee180abe" "0f4c7801682cb48872eef130741c7c25531c250c" "d6572e411d235e387834d00abb674dd319862b2b")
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
