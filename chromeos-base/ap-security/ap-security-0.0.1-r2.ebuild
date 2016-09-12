# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT="888ba5c81415398f202c32ffc94843b0bd8828c7"
CROS_WORKON_TREE="d09ffcdbd05e8238c286d139d73f14f5c353762b"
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