# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

EAPI=4

CROS_WORKON_COMMIT="18ae402da68f2338ee5fb4877f59b08652be4896"
CROS_WORKON_TREE="ad95e96c3cf224830d93f8802f6b67cf581a2a22"
CROS_WORKON_PROJECT="chromeos/ap-daemons"
CROS_WORKON_LOCALNAME="platform/ap-daemons"
CROS_WORKON_SUBDIRS_TO_COPY="autotest"

inherit cros-workon

DESCRIPTION="Jetstream autotest support code"
LICENSE="GPL-2"
SLOT="0"
KEYWORDS="*"

RDEPEND=""
DEPEND="${RDEPEND}"

src_install() {
	insinto "${AUTOTEST_BASE}"/client
	doins -r "${S}"/autotest/client/cros
	insinto "${AUTOTEST_BASE}"/server
	doins -r "${S}"/autotest/server/cros
	insinto "${AUTOTEST_BASE}"
	doins -r "${S}"/autotest/test_suites
}
