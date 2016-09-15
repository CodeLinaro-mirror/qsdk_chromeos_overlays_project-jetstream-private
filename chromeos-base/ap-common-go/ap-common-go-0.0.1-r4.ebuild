# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT="c89977a14103b30aa169c8dc00be703365b0b9e1"
CROS_WORKON_TREE="00623a54479af9b667cd4569832f7ee5e4f048a9"
DESCRIPTION="Go support libraries for Jetstream"

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"
IUSE="test"

CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME="platform/ap"
CROS_WORKON_PROJECT="chromeos/ap"

CROS_GO_PACKAGES=(
	"chromeos/ap/syslog"
	"chromeos/ap/uma"
)

inherit cros-workon cros-go libchrome

RDEPEND="
	chromeos-base/metrics
	"

DEPEND="${RDEPEND}"

src_unpack() {
	cros-workon_src_unpack

	S="${S}/common"

	# TODO(kemp): This is terrible, but it saves any package that depends on
	# this package from having to set a CGO_LDFLAGS variable.
	sed -i -e "s/##BASE_VERSION##/${BASE_VER}/" \
		"${S}/src/chromeos/ap/uma/uma.go"
}
