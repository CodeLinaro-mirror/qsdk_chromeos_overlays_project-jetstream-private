# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Distributed under the terms of the GNU General Public License v2

EAPI=5

CROS_WORKON_COMMIT="0f6fd950032a38e455f9c569eb5f490affbe6efd"
CROS_WORKON_TREE="36c75cbb3ab6714da4fdb530de5630c1f3be4dbc"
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