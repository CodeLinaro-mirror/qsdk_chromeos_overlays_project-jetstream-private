#!/bin/sh
# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.
#
# Emit upstart signals when devices are added or removed in a manner compatible
# with the udev bridging in newer versions of upstart.

if [ -z "${SUBSYSTEM}" ]; then
  logger -t "$0" "Missing SUBSYSTEM environment variable."
  exit -1
fi

translate_action() {
  local action=$1
  case ${action} in
    add) echo "added" ;;
    move) echo "moved" ;;
    remove) echo "removed" ;;
  esac
}

initctl emit "${SUBSYSTEM}-device-$(translate_action ${ACTION})" \
  "INTERFACE=${INTERFACE}"
