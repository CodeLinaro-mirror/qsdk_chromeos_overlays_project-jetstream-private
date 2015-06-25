# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

EAPI=4

CROS_WORKON_COMMIT="57f903505dd4c30c24338c493c1ea7a3a7ed7a7b"
CROS_WORKON_TREE="0ce5dd786dca895e8d095e9403f24f5a29a9f2bb"
CROS_WORKON_PROJECT="chromeos/ap-daemons"
CROS_WORKON_LOCALNAME="platform/ap-daemons"
CROS_WORKON_SUBDIRS_TO_COPY="autotest"

AUTOTEST_PATH="autotest"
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
	+tests_jetstream_ApiServerDeveloperConfiguration
	+tests_jetstream_GcdCommands
	+tests_jetstream_LanAddress
	+tests_jetstream_NetworkInterfaces
	+tests_jetstream_WanCustomDns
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
