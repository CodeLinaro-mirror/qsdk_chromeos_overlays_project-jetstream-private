# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT="64c04c66746a5d142d57b3e5fbc1fb4701df2cf4"
CROS_WORKON_TREE="5190ca5bfaf4b38833f19a7cdd9ebdf2b1e6fa94"
CROS_WORKON_INCREMENTAL_BUILD=1
CROS_WORKON_LOCALNAME=(
	"platform/ap/security"
)
CROS_WORKON_PROJECT=(
	"chromeos/ap/security"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform/ap/security"
)

PLATFORM_SUBDIR="security"

DESCRIPTION="Jetstream security daemons and scripts."

inherit cros-workon

LICENSE="BSD-Google"
SLOT="0"
KEYWORDS="*"

RDEPEND=""

DEPEND="
	${RDEPEND}
	"

src_install() {
	insinto /etc/
	doins -r platform/ap/security/etc/*
}