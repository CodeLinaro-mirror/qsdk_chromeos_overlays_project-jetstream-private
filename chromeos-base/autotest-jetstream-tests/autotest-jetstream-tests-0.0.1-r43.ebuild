# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

EAPI=4

CROS_WORKON_COMMIT="cc6bcb2991d9f7f0b47d4cf44667c46bfbb8dea3"
CROS_WORKON_TREE="4d528bc7709a20350c8ae6d5669eb72022e667b1"
CROS_WORKON_PROJECT="chromeos/ap-daemons"
CROS_WORKON_LOCALNAME="platform/ap-daemons"
CROS_WORKON_SUBDIRS_TO_COPY="autotest"

AUTOTEST_CLIENT_SITE_TESTS="autotest/client/site_tests"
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

CLIENT_TESTS="
	+tests_jetstream_LanAddress
	+tests_jetstream_NetworkInterfaces
"

SERVER_TESTS="
	+tests_jetstream_Connect
	+tests_jetstream_LanAddressPool
	+tests_jetstream_SetSsidPsk
	+tests_jetstream_SetSsidPsk.no_specific_bbsids
	+tests_jetstream_WanStaticIP
	+tests_jetstream_WanStaticIP.no_client_no_fixed_addresses
"

IUSE_TESTS="${CLIENT_TESTS} ${SERVER_TESTS}"

IUSE="${IUSE} ${IUSE_TESTS}"

AUTOTEST_FILE_MASK="*.a *.tar.bz2 *.tbz2 *.tgz *.tar.gz"
