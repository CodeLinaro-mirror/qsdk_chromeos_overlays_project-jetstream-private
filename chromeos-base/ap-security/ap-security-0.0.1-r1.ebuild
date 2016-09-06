# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT="556f0fa6d81d160f924b92e1d9ff5d812569850d"
CROS_WORKON_TREE="4b825dc642cb6eb9a060e54bf8d69288fbee4904"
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