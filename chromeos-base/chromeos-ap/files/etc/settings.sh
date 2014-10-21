#!/bin/sh
# Copyright 2014 The Chromium OS Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

# Temporary solution for settings (for m0 only)

default_file=/etc/default.settings
conf_file=/mnt/stateful_partition/current.settings

get_value() {
  local key="$1" value

  # Read the value from the configuration file.
  value=$(get_key_value "${conf_file}" "${key}")

  # If the value is empty or not present, then fall back to the default file.
  if [ -z "${value}" ]; then
    value=$(get_key_value "${default_file}" "${key}")
  fi

  # This could still be empty if no default is present.
  echo "${value}"
}

get_key_value() {
  local file="$1" key="$2"

  if [ -f "${file}" ]; then
    # Return the first entry, removing quotes, and preserve embedded "="
    # characters.
    sed -n -e s/\"//g -e "/^${key}[[:space:]]*=/{s:^[^=]*=::p;q}" "${file}"
  fi
}
