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
  abort_if_interface_exists "allspark0"

  # TODO(gdk): Bring these VLAN assignments inline with the Allspark-G physical
  # markings before shipping.
  ip link add link "${INTERFACE}" name "${WAN0}" type vlan id 1
  ip link add link "${INTERFACE}" name "${LAN0}" type vlan id 2

  # Rename the underlying interface to prevent it being picked up by udev rules
  # designed to handle unrenamed USB ethernet adapters.
  ip link set dev "${INTERFACE}" name "allspark0" up

  brctl addif "${LAN_BRIDGE}" "${LAN0}"
}

case "$(printf "${ID_MODEL_ENC}")" in
  "AE-15W 10/100 Eth")
    configure_allspark_e
    ;;
  "AG-15W 2xGig Eth")
    configure_allspark_g
    ;;
  "USB 10/100 LAN")
    # This rule matches the Allspark-E prototypes manufactured before their
    # iProduct was changed to be unique to the product line.  Given the
    # prevalence of the older units it is impractical to remove this.
    configure_allspark_e
    ;;
  "USB 10/100/1000 LAN")
    # TODO(gdk): This rule matches pre-EVT Allspark-G prototypes, remove it once
    # the prototypes are retired and users are on EVT hardware.
    configure_allspark_g
    ;;
  *)
    logger -t "${log_name}" "Unsupported USB ethernet adapter: " \
      "VID = ${ID_VENDOR_ID}, PID = ${ID_MODEL_ID}, model = \"${ID_MODEL}\""
    ;;
esac
