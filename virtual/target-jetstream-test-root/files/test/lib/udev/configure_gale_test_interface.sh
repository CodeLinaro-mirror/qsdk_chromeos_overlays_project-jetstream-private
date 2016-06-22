#!/bin/bash

# Copyright 2016 The Chromium OS Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

. /usr/share/ap/constants.sh

log_name=$(basename $0)

abort_if_interface_exists() {
  local name="$1"
  if [ -d /sys/class/net/${name} ]; then
    logger -t "${log_name}" "Interface ${name} already exists, aborting!"
    exit 1
  fi
}

case "${DEVPATH}" in
  *"2-1.2"*)
    abort_if_interface_exists "${WAN0}"
    ip link set dev "${INTERFACE}" name "${WAN0}"
    ;;
  *"2-1.3"*)
    abort_if_interface_exists "${LAN0}"
    ip link set dev "${INTERFACE}" name "${LAN0}"
    ;;
  *)
    logger -t "${log_name}" "Ignoring ${INTERFACE}, unknown topology."
    ;;
esac
