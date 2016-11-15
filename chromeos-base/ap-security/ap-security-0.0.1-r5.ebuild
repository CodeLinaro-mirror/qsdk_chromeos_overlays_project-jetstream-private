# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT="300e91a67d6ad35e6d0812af33936ec0f626e728"
CROS_WORKON_TREE="a8967fc0d4a5c1beb8a35165734dbcb696070aa8"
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