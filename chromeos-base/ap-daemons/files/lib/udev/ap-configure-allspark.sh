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

configure_allspark_e() {
  abort_if_interface_exists "${WAN0}"

  ip link set dev "${INTERFACE}" name "${WAN0}"
}

configure_allspark_g() {
  abort_if_interface_exists "${WAN0}"
  abort_if_interface_exists "${LAN0}"

  # TODO(gdk): Bring these VLAN assignments inline with the Allspark-G physical
  # markings before shipping.
  ip link add link "${INTERFACE}" name "${WAN0}" type vlan id 1
  ip link add link "${INTERFACE}" name "${LAN0}" type vlan id 2

  brctl addif "${LAN_BRIDGE}" "${LAN0}"
}

# TODO(gdk): This per-model detection logic will be folded into a single switch
# on the iProduct of the device once the Allspark-E descriptors are finalized.
if [ "${ID_VENDOR_ID}" = "0bda" ] && [ "${ID_MODEL_ID}" = "8152" ]; then
  configure_allspark_e
  exit 0
fi

model=$(printf "${ID_MODEL_ENC}")
if [ "${mode}" = "Allspark-G" ]; then
  configure_allspark_g
  exit 0
fi

logger -t "${log_name}" "Unknown Allspark configuration: " \
  "VID = ${ID_VENDOR_ID}, PID = ${ID_MODEL_ID}, model = \"${ID_MODEL}\""
