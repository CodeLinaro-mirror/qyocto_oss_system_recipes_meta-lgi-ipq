/*
 * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
 * SPDX-License-Identifier: ISC
 */

#include<stdio.h>
#include<stdlib.h>
#include<sys/mman.h>
#include<fcntl.h>           /* For O_* constants */
#include<sys/stat.h>        /* For mode constants */
#include<sys/mman.h>
#include<string.h>
#include<sys/file.h>
#include"qcconfig.h"
#include"qcconfig_utils.h"

int qcconfig_get_param(const char *param, char *value, int size) {

    int ret;
    if(load_conf_file() < 0) {
        system("cp -f /usr/ccsp/config.db /nvram/config.db");
        load_conf_file();
    }

    if(getValue(param, value, size) < 0)
	{
        return -1;
	}

    return 0;
}

int qcconfig_set_param(const char *param, const char *value) {

    int ret;
    if(load_conf_file() < 0) {
        system("cp -f /usr/ccsp/config.db /nvram/config.db");
        load_conf_file();
    }

    if(add_node(param, value) < 0)
	{
        return -1;
	}

    return 0;
}

int qcconfig_unset_param(const char *param) {

    int ret;
    if(load_conf_file() < 0) {
        system("cp -f /usr/ccsp/config.db /nvram/config.db");
        load_conf_file();
    }

    if(del_node(param) < 0)
	{
        return -1;
	}

    return 0;
}
