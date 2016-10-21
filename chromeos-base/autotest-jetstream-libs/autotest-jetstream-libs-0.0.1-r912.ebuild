# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

EAPI=4

CROS_WORKON_COMMIT="0971319b051b729966f0ae00732cadef59073552"
CROS_WORKON_TREE="6db42a5e47f8c026848195de28dcb68b773a391f"
CROS_WORKON_PROJECT="chromeos/ap-daemons"
CROS_WORKON_LOCALNAME="platform/ap-daemons"

inherit cros-workon

DESCRIPTION="Jetstream autotest support code"
LICENSE="GPL-2"
SLOT="0"
KEYWORDS="*"

RDEPEND=""
DEPEND="${RDEPEND}"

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
