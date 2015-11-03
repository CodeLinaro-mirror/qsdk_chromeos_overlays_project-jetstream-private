# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

EAPI=4

CROS_WORKON_COMMIT="9ffd6444a6ea04b4d0614a3634966cc7f271cef2"
CROS_WORKON_TREE="2dcff19ca4171154f583bd48674ca71a71fcb6f1"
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
	+tests_jetstream_DiagnosticReport
	+tests_jetstream_GcdCommands
	+tests_jetstream_NetworkInterfaces
	+tests_jetstream_PortForwarding
	+tests_jetstream_WanCustomDns
"

SERVER_TESTS="
	+tests_jetstream_AuxRadioReboot
	+tests_jetstream_BridgeMode
	+tests_jetstream_ClientCount
	+tests_jetstream_Connect
	+tests_jetstream_Oobe
	+tests_jetstream_SetSsidPsk
	+tests_jetstream_WanStaticIP
	+tests_jetstream_Waveguide
"

IUSE_TESTS="${CLIENT_TESTS} ${SERVER_TESTS}"

IUSE="${IUSE} ${IUSE_TESTS}"

AUTOTEST_FILE_MASK="*.a *.tar.bz2 *.tbz2 *.tgz *.tar.gz"
