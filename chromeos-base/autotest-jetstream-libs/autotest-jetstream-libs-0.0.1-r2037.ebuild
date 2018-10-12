# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

EAPI=4

CROS_WORKON_COMMIT=("65fdb31b1916aaa1e26be0a973d7df6e86502328" "ea0693298f49d89a317c1682a92f5ace1b6c0f5f")
CROS_WORKON_TREE=("537739177aadf6cba17d6c681f19daeb3da975ee" "3e05305df436a66088d46756872c6fc246b1b096")
CROS_WORKON_PROJECT=(
	"chromeos/ap"
	"chromeos/ap-daemons"
)
CROS_WORKON_LOCALNAME=(
	"platform/ap"
	"platform/ap-daemons"
)
CROS_WORKON_DESTDIR=(
	"${S}/platform/ap"
	"${S}/platform/ap-daemons"
)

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
	protoc -I"${S}" -I"${S}"/platform/ap/common \
		"${S}"/platform/ap/common/storage/datapol/annotations/proto/retention_annotations.proto \
		--python_out="${T}"
	protoc -I"${S}" -I"${S}"/platform/ap/common \
		"${S}"/platform/ap/common/storage/datapol/annotations/proto/semantic_annotations.proto \
		--python_out="${T}"
	protoc -I"${S}" -I"${S}"/platform/ap/common \
		"${S}"/platform/ap/common/storage/datapol/annotations/proto/st_annotations_example.proto \
		--python_out="${T}"
	protoc -I"${S}" -I"${S}"/platform/ap/common/vorlon-message \
		-I"${S}"/platform/ap/common \
		"${S}"/platform/ap/common/vorlon-message/family_hub.proto \
		"${S}"/platform/ap/common/vorlon-message/hue_bridge.proto \
		"${S}"/platform/ap/common/vorlon-message/hybrid_device_message.proto \
		"${S}"/platform/ap/common/vorlon-message/infra.proto \
		"${S}"/platform/ap/common/vorlon-message/network_service.proto \
		"${S}"/platform/ap/common/vorlon-message/wifi_service.proto \
		--python_out="${T}"
	protoc -I"${S}" -I"${S}"/platform/ap/common/vorlon-message \
		-I"${S}"/platform/ap/common \
		"${S}"/platform/ap/common/vorlon-message/command.proto \
		--python_out="${T}"
	protoc -I"${S}" -I"${S}"/platform/ap/common/vorlon-message \
		-I"${S}"/platform/ap/common \
		"${S}"/platform/ap/common/vorlon-message/configuration.proto \
		--python_out="${T}"
	protoc -I"${S}" -I"${S}"/platform/ap/common/vorlon-message \
		-I"${S}"/platform/ap/common \
		"${S}"/platform/ap/common/vorlon-message/upstream_message.proto \
		--python_out="${T}"
	protoc --proto_path="${S}" \
		"${S}"/platform/ap/diagnostics/diagnostic_report.proto \
		--python_out="${T}"
}

src_install() {
	insinto "${AUTOTEST_BASE}"/client
	doins -r "${S}"/platform/ap-daemons/autotest/client/cros
	doins -r "${S}"/platform/ap-daemons/autotest/client/common_lib
	insinto "${AUTOTEST_BASE}"/server
	doins -r "${S}"/platform/ap-daemons/autotest/server/cros
	insinto "${AUTOTEST_BASE}"
	doins -r "${S}"/platform/ap-daemons/autotest/test_suites

	insinto "${AUTOTEST_BASE}"/client/common_lib/cros/jetstream

	touch "${T}"/platform/ap/common/storage/__init__.py
	touch "${T}"/platform/ap/common/storage/datapol/__init__.py
	touch "${T}"/platform/ap/common/storage/datapol/annotations/__init__.py
	touch "${T}"/platform/ap/common/storage/datapol/annotations/proto/__init__.py
	doins -r "${T}"/platform/ap/common/storage
	doins -r "${T}"/platform/ap/common/vorlon_message/*.py
	doins -r "${T}"/platform/ap/diagnostics/*.py
	insinto "${AUTOTEST_BASE}"/client/common_lib/cros/jetstream/storage/datapol/annotations/proto
	doins -r "${T}"/platform/ap/common/storage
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
	rsync -aL ${S}/platform/ap-daemons/autotest/ "${testdir}"/autotest_lib
	pushd "${testdir}"

	touch autotest_lib/__init__.py
	touch autotest_lib/server/__init__.py
	touch autotest_lib/server/cros/__init__.py
	for unit_test in "${UNITTESTS[@]}"; do
		python -m "${unit_test}" || die "unit test failed"
	done
	popd
}
