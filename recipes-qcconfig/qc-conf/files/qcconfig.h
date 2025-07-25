/*
 * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
 * SPDX-License-Identifier: ISC
 */

#ifndef __QCCONFIG_H__
#define  __QCCONFIG_H__
#define MAX_SIZE  256
#define MAX_SIZE_DB  10000
#define CONFIG_FILE "/nvram/config.db"
#define CCSP_CONFIG "/usr/ccsp/config.db"
#define RETURN_ERR -1
#define RETURN_OK 0
#define MAX_LINE_SIZE

typedef struct Node {
    unsigned long hash;
    char key[MAX_SIZE];
    char value[MAX_SIZE];
} Node;

int add_node(char *key, char *value);
int load_conf_file();
int update_db();
int update(char *key, char *value);
int verify(char *key, char *value);
int getValue(char *key, char *value, int size);
int del_node(char *key);
int show();
int sync_db(Node *node);

#endif
