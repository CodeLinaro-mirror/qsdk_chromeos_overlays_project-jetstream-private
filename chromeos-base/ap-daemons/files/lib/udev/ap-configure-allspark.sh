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

case "$(printf "${ID_MODEL_ENC}")" in
  "AE-15W 10/100 Eth")
    configure_allspark_e
    ;;
  "USB 10/100 LAN")
    # This rule matches the Allspark-E prototypes manufactured before their
    # iProduct was changed to be unique to the product line.  Given the
    # prevalence of the older units it is impractical to remove this.
    configure_allspark_e
    ;;
  *)
    logger -t "${log_name}" "Unsupported USB ethernet adapter: " \
      "VID = ${ID_VENDOR_ID}, PID = ${ID_MODEL_ID}, model = \"${ID_MODEL}\""
    ;;
esac
