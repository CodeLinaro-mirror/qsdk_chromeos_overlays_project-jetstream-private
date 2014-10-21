#!/bin/sh
# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

if [ -z "${INTERFACE}" ]; then
  echo "$0 \$INTERFACE not set"
  exit 1
fi

ifconfig ${INTERFACE} up
brctl addif br-lan ${INTERFACE}
