// Copyright 2015 The Chromium OS Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.
//
// This defines the Jetstream light control API.  The implementation of this
// interface is provided by each board overlay (if applicable) and is
// dynamically loaded.  The library name must be "liblightcontrol.so.1".

#ifndef AP_LIGHT_CONTROL_H_
#define AP_LIGHT_CONTROL_H_

#include <stdbool.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

// Initialize the light library.  The developer_mode parameter indicates whether
// the device is booted into developer mode or not.
void light_init(bool developer_mode);

// Sets whether the system was booted into developer mode or not.  Since this
// cannot change at runtime, this function is used only for testing.
void light_set_developer_mode(bool active);

// Returns the current value of the developer mode setting, as set by either the
// call to light_init or the most recent call to light_set_developer_mode.
bool light_get_developer_mode();

// Sets whether the system is waiting for a user action.  This flag alters the
// lighting in various modes but doesn't switch or restart the current mode.
void light_set_user_action_required(bool required);

// Returns the current value of the user action required setting.
bool light_get_user_action_required();

// Sets whether the system is performing a required user action.  This flag only
// applies when user action required is true.  This flag alters the lighting in
// various modes but doesn't switch or restart the current mode.
void light_set_user_action_in_progress(bool in_progress);

// Returns the current value of the user action in progress setting.
bool light_get_user_action_in_progress();

// Sets the device lighting to indicate normal operation mode.
void light_normal_operation();

// Sets the device lighting to indicate an operation is currently in progress.
void light_operation_in_progress();

// Sets the device lighting to indicate an operation has successfully completed.
void light_operation_successful();

// Sets the device lighting to indicate an operation has failed to complete.
void light_operation_failed();

// Sets the device lighting to indicate that the WAN connection has failed.
// The dev_mode parameter must be set to indicate whether or not the device is
// currently in developer mode.
void light_wan_failure();

// Sets the device lighting to indicate that the device has suffered a critical
// failure and is not operational.
void light_critical_failure();

// Sets the brightness of the device lighting where 0 is off and 255 is
// maximum brightness.
void light_set_master_brightness(uint8_t brightness);

// Returns true if the ambient brightness sensor is available, and the
// current ambient brightness level will be returned via the output argument.
bool light_get_ambient_brightness(uint8_t *level);

// Returns the path to the proximity sensor if available.  Returns NULL
// otherwise.
const char *light_get_proximity_device_path();

#ifdef __cplusplus
}  // extern "C"
#endif

#endif  // AP_LIGHT_CONTROL_H_
