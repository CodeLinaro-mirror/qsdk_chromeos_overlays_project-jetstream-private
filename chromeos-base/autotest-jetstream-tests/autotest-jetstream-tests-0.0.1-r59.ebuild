# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

EAPI=4

CROS_WORKON_COMMIT="97d4e6e14c5a4aac349b1811ad06295b7a3cbd64"
CROS_WORKON_TREE="eb3c742ffd65f5cdcf28064d097c72e182ecc6a6"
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
