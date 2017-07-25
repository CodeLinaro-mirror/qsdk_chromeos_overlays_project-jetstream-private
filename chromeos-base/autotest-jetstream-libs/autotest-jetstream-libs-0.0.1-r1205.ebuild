# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

EAPI=4

CROS_WORKON_COMMIT="fbdce5512ec8734e3c08aa6a34c312b3da67e75b"
CROS_WORKON_TREE="cdbeb87e7c85c03ad739c66d06222740ecdb3b2e"
CROS_WORKON_PROJECT="chromeos/ap-daemons"
CROS_WORKON_LOCALNAME="platform/ap-daemons"

inherit cros-workon

DESCRIPTION="Jetstream autotest support code"
LICENSE="GPL-2"
SLOT="0"
KEYWORDS="*"

RDEPEND=""
DEPEND="${RDEPEND}"

UNITTESTS=(
	"autotest_lib.server.cros.jetstream.external.iperf_parser_unittest"
)

src_compile() {
	protoc --proto_path="${S}" "${S}"/diagnostics/diagnostic_report.proto \
		--python_out="${T}"
}

src_install() {
	insinto "${AUTOTEST_BASE}"/client
	doins -r "${S}"/autotest/client/cros
	doins -r "${S}"/autotest/client/common_lib
	insinto "${AUTOTEST_BASE}"/server
	doins -r "${S}"/autotest/server/cros
	insinto "${AUTOTEST_BASE}"
	doins -r "${S}"/autotest/test_suites

	insinto "${AUTOTEST_BASE}"/client/common_lib/cros/jetstream
	doins -r "${T}"/diagnostics/*.py
}

src_test() {
	# A preferred approach would be to test using a full autotest
	# tree, running the unit tests via unittest_suite.  However,
	# since autotest has a dependency on this package via the
	# virtual autotest-libs, we can't bring in autotest without
	# creating a dependency cycle. So for now, unit tests must
	# not depend on autotest code.

	testdir="${T}"/test_runner
	mkdir "${testdir}"
	rsync -aL autotest/ "${testdir}"/autotest_lib
	pushd "${testdir}"

	touch autotest_lib/__init__.py
	touch autotest_lib/server/__init__.py
	touch autotest_lib/server/cros/__init__.py
	for unit_test in "${UNITTESTS[@]}"; do
		python -m "${unit_test}" || die "unit test failed"
	done
	popd
}
