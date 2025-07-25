/*
 * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
 * SPDX-License-Identifier: ISC
 */

#ifndef QCCONFIG_CLI_H
#define QCCONFIG_CLI_H

int qcconfig_get_param(const char *param, char *value, int size);
int qcconfig_set_param(const char *param, const char *value);
int qcconfig_unset_param(const char *param);

#endif
