# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

EAPI=4

CROS_WORKON_COMMIT="3c07d99d5ef9aebed79a781741bbe93edb30e3ef"
CROS_WORKON_TREE="0724984c2eb8807a9490a4df78f9f84bd39dbb48"
CROS_WORKON_PROJECT="chromeos/ap-daemons"
CROS_WORKON_LOCALNAME="platform/ap-daemons"
CROS_WORKON_SUBDIRS_TO_COPY="autotest"

AUTOTEST_SERVER_SITE_TESTS="autotest/server/site_tests"

inherit cros-workon autotest

DESCRIPTION="Jetstream autotest tests"
LICENSE="GPL-2"
SLOT="0"
KEYWORDS="*"
IUSE="+autotest"

RDEPEND="
  chromeos-base/autotest-jetstream-libs
"
DEPEND="${RDEPEND}"

IUSE_TESTS="
	+tests_jetstream_Connect
	+tests_jetstream_LanAddressPool
	+tests_jetstream_SetSsidPsk
	+tests_jetstream_SetSsidPsk.no_specific_bbsids
	+tests_jetstream_WanStaticIP
"

IUSE="${IUSE} ${IUSE_TESTS}"

AUTOTEST_FILE_MASK="*.a *.tar.bz2 *.tbz2 *.tgz *.tar.gz"
