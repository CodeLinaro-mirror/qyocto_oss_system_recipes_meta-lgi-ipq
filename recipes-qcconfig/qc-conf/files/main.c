/*
 * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
 * SPDX-License-Identifier: ISC
 */

#include "qcconfig.h"
#include "string.h"
#include <stdio.h>
#include <stdlib.h>
#include <sys/file.h>

#define BUFSIZE 256

void printUsage()
{
    char buffer[BUFSIZE]  =  " \r\n \
    qc-config set key value \r\n \
    qc-config get key \r\n \
    qc-config del key \r\n \
    qc-config update key value \r\n \
    qc-config show \r\n ";
    printf("==============================================================\r\n");
    printf("%s ", buffer);
    printf("==============================================================\r\n");

    return;
}

int main(int argc, char* argv[])
{
    char key[BUFSIZE] = {0};
    char value[BUFSIZE] = {0};
    if (argc == 1) {
        printUsage();
        return RETURN_OK;
    }

    if (argc >= 2) {
        if(load_conf_file() < 0) {
            system("cp -f /usr/ccsp/config.db /nvram/config.db");
            load_conf_file();
        }

        if (strcmp ("set", argv[1]) == 0) {
            if (argc == 4) {
                strlcpy(key, argv[2], sizeof(key));
                strlcpy(value, argv[3], sizeof(value));
                add_node(key, value);
                return RETURN_OK;
            }
            printUsage();
        }

        if (strcmp("get", argv[1]) == 0)  {
            if (argc == 3) {
                strlcpy(key, argv[2], sizeof(key));
                getValue(key, value, sizeof(value));
                printf("%s\n", value);
                return RETURN_OK;
            }
            printUsage();
        }

        if (strcmp("del", argv[1]) == 0)  {
            if (argc == 3) {
                strlcpy(key, argv[2], sizeof(key));
                del_node(key);
                return RETURN_OK;
            }
        }

        if (strcmp("update", argv[1]) == 0) {
            if (argc == 4) {
                strlcpy(key, argv[2], sizeof(key));
                strlcpy(value, argv[3], sizeof(value));
                update(key, value);
                return RETURN_OK;
            }
            printUsage();
        }

        if (strcmp("show", argv[1]) == 0) {
            if (argc == 2) {
                show();
                return RETURN_OK;
            }
            printUsage();
        }
    }

    return RETURN_OK;
}

