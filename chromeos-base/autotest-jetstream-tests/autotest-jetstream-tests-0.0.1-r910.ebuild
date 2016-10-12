# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

EAPI=4

CROS_WORKON_COMMIT="dacdcfcb7b0c0a4bea6da7b5fb5abcbd407ba049"
CROS_WORKON_TREE="34538ec8a323cd8913fb58059d6d1d9f7b339d8b"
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
	+tests_jetstream_ApiServerAttestation
	+tests_jetstream_ApiServerDeveloperConfiguration
	+tests_jetstream_DiagnosticReport
	+tests_jetstream_DnsQuery
	+tests_jetstream_GcdCommands
	+tests_jetstream_GuestFirewall
	+tests_jetstream_GuestInterfaces
	+tests_jetstream_LocalApi
	+tests_jetstream_NetworkInterfaces
	+tests_jetstream_PortForwarding
	+tests_jetstream_PrioritizedDevice
	+tests_jetstream_WanCustomDns
"

SERVER_TESTS="
	+tests_jetstream_BridgeMode
	+tests_jetstream_ChannelChangeStress
	+tests_jetstream_ClientCount
	+tests_jetstream_ClientHistoricalUsage
	+tests_jetstream_CloudBridgeMode
	+tests_jetstream_Connect
	+tests_jetstream_DhcpNaming
	+tests_jetstream_Groobe
	+tests_jetstream_LedBrightness
	+tests_jetstream_MdnsNaming
	+tests_jetstream_Mesh
	+tests_jetstream_MeshExample
	+tests_jetstream_Oobe
	+tests_jetstream_OobeViaClient
	+tests_jetstream_PrioritizeDeviceViaCloud
	+tests_jetstream_RealtimeTraffic
	+tests_jetstream_Reboot
	+tests_jetstream_RebootBridgeMode
	+tests_jetstream_RebootViaCloud
	+tests_jetstream_RenameDevice
	+tests_jetstream_SetSsidPsk
	+tests_jetstream_SoftRebootStress
	+tests_jetstream_WanStaticIP
	+tests_jetstream_WanStaticIPViaCloud
	+tests_jetstream_Waveguide
	+tests_jetstream_WeaveConfigChange
"

IUSE_TESTS="${CLIENT_TESTS} ${SERVER_TESTS}"

IUSE="${IUSE} ${IUSE_TESTS}"

AUTOTEST_FILE_MASK="*.a *.tar.bz2 *.tbz2 *.tgz *.tar.gz"
