/*
 * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
 * SPDX-License-Identifier: ISC
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <error.h>
#include <unistd.h>
#include "qcconfig.h"
#include <fcntl.h>

Node node[MAX_SIZE_DB] = {0};
static size_t count = 0;

/**
 * To generate has value for a string
 * @param char* string value of hash to be gnerated
 * @return long hash value of the string
 */
unsigned long hash(unsigned char *str) {
    unsigned long hash = 5381;
    int c;

    while (c = *str++)
        hash = ((hash << 5) + hash) + c; /* hash * 33 + c */
    return hash;
}

/**
 * To update Node array with new value
 * @param key string value of key
 * @param value string of new value
 * @param position location in Array
 */
int updateNode(char *key, char *value, int position) {
    strlcpy(node[position].key, key, sizeof(node[position].key));
    strlcpy(node[position].value, value, sizeof(node[position].value));
    update_db();
    return RETURN_OK;
}

/**
 * To update the node with new value
 * @param key value to be updated
 * @param value New value for the key
 * @return -1 if updated succesfully
 */
int update(char *key, char *value) {
    unsigned long hash_value = hash(key);
    for(int i = 0; i < count; i++) {

        if (node[i].hash == hash_value) {
            updateNode(key, value, i);
            return RETURN_OK;
        }
    }
    add_node(key, value);
    return RETURN_ERR;
}

/**
 * To verify the key value pair is present in db
 * @param key value to be checked
 * @return 0 if key & value is present in the db
 */
int verify(char *key, char *value) {
    unsigned long hash_value = hash(key);
    for (int i = 0; i < count; i++) {
        if (node[i].hash == hash_value) {
            return RETURN_OK;
        }
    }
    return RETURN_ERR;
}

/**
 * To add new value to DB
 * @param key value to be added
 * @param value Value for the key
 * @return 0 if key and value are added
 */
int add_node(char *key, char *value) {

    if (verify(key, value) == 0) {
        update(key, value);
        return RETURN_OK;
    }

    if (key != NULL && value != NULL) {
        strlcpy(node[count].key, key, sizeof(node[count].key));
        strlcpy(node[count].value, value, sizeof(node[count].value));
        node[count].hash = hash(key);
        sync_db(&node[count]);
        count++;
        return RETURN_OK;
    }
    return RETURN_ERR;
}

/**
 * Private function to generate key value pair from
 * db line
 */
int set_value(char *line, Node *node) {
    char *token;
    char *saveptr;
    token = strtok_r(line, "=", &saveptr);
    if(token != NULL)
    {
        strlcpy(node->key, token, sizeof(node->key));
        node->hash = hash(node->key);

        token = strtok_r(NULL, "\n", &saveptr);
        if(token != NULL)
        {
            strlcpy(node->value, token, sizeof(node->value));
        }
    }

    count++;
    return RETURN_OK;
}

/**
 * To load the configuration from DB file
 */
int load_conf_file() {
    int load_file = -1;
    char buffer[MAX_SIZE];
    size_t len = 0;
    ssize_t read;
    char * line = NULL;
    count = 0;
    int i = 0;

    FILE *fptr = fopen(CONFIG_FILE, "r");

    if (fptr == NULL) {
        printf("qc-config Error in load config file \n ");
        return RETURN_ERR;
    }

    load_file = fileno(fptr);
    if(load_file == -1)
    {
        printf("qc-config Error to get the fd in load config file \n");
        return RETURN_ERR;
    }

    if(flock(load_file, LOCK_SH) == -1)
    {
        printf("qc-config Error in Locking the default config file");
        return RETURN_ERR;
    }

    while ((read = getline(&line, &len, fptr)) != -1) {
        set_value(line, node + count);
    }

    free(line);
    if(flock(load_file,LOCK_UN) == -1)
    {
        printf("qc-config Error in Unlocking the default config file \n");
        return RETURN_ERR;
    }

    fclose(fptr);
    return RETURN_OK;
}


/**
 * Private function to sync the node to file
 */
int sync_db(Node *node) {
    int conf_num = -1;
    FILE *config = fopen(CONFIG_FILE, "a");
    if(config == NULL)
    {
        printf("qc-config Error In Opening config file \n");
        return RETURN_ERR;

    }
    conf_num = fileno(config);

    if(flock(conf_num, LOCK_EX) == -1)
    {
        printf("qc-config Error In Locking the config file \n");
        fclose(config);
        return RETURN_ERR;
    }

    fprintf(config, "%s=%s\n",  node->key, node->value);

    if(fflush(config) == EOF)
    {
        flock(conf_num, LOCK_UN);
        fclose(config);
        printf("qc-config Error In flushing the config file \n");
        return RETURN_ERR;
    }

    if(fsync(conf_num) == -1)
    {
        flock(conf_num, LOCK_UN);
        fclose(config);
        printf("qc-config Error In syncing the config file \n");
        return RETURN_ERR;
    }

    if(flock(conf_num, LOCK_UN) == -1)
    {
        fclose(config);
        printf("qc-onfig Error In closing the config file \n");
        return RETURN_ERR;
    }

    fclose(config);
    return RETURN_OK;
}

/**
 * To update the current node buffer to file
 */
int update_db() {
    int temp_num = -1;
    FILE *tempFile = fopen("/nvram/temp.db", "w+");
    if(tempFile == NULL)
    {
        printf("qc-config Error In Opening temp file \n");
        return RETURN_ERR;

    }
    temp_num = fileno(tempFile);

    if(flock(temp_num, LOCK_EX) == -1)
    {
        printf("qc-config Error In Locking the temp file \n");
        fclose(tempFile);
        return RETURN_ERR;
    }

    for (int i = 0; i < count; i++ ) {
        if ( node[i].key != NULL && node[i].value != NULL) {
                fprintf(tempFile, "%s=%s\n", node[i].key, node[i].value);
        }
    }

    if(fflush(tempFile) == EOF)
    {
        flock(temp_num, LOCK_UN);
        fclose(tempFile);
        printf("qc-config Error In flushing the temp file \n");
        return RETURN_ERR;
    }

    if(fsync(temp_num) == -1)
    {
        flock(temp_num, LOCK_UN);
        fclose(tempFile);
        printf("qc-onfig Error In syncing the temp file \n");
        return RETURN_ERR;
    }

    if(rename("/nvram/temp.db", CONFIG_FILE) == -1)
    {
        flock(temp_num, LOCK_UN);
        fclose(tempFile);
        printf("qc-onfig Error In renaming  the temp file \n");
        return RETURN_ERR;
    }

    if(flock(temp_num, LOCK_UN) == -1)
    {
        fclose(tempFile);
        printf("qc-onfig Error In closing the temp file \n");
        return RETURN_ERR;
    }
    fclose(tempFile);
    return RETURN_OK;
}

/**
 * To get the key value from db
 * @param key To which value to be generated
 * @param value char buffer to get the value
 * @return 0 if value retrieved succesfully
 *
 */
int  getValue(char *key, char *value, int size) {
    int len  = 0;
    unsigned long hash_value = hash(key);
    for (int i = 0; i < count; i++) {
        if (hash_value == node[i].hash) {
            len = strlen(node[i].value);
            if (len >= size) {
                memcpy(value, node[i].value, size - 1);
                value[size - 1] = '\0';
            } else {
                memcpy(value, node[i].value, len + 1);
            }
            return RETURN_OK;
        }
    }
    return RETURN_ERR;
}

int del_node(char *key) {
    unsigned long hash_value = hash(key);
    for (int i = 0; i < count; i++) {
        if (hash_value == node[i].hash) {
            for (int j = i; j < count; j++ ) {
                node[j] = node[j + 1];
            }
            count -= 1;
            update_db();
        }
    }
    return RETURN_OK;
}

int show() {
    FILE *readfile = fopen(CONFIG_FILE, "r");
    int read_size = 0;
    #define READ_BUFF_SIZE 64
    char buffer[READ_BUFF_SIZE] = {0};

    if(readfile == NULL) {
        fprintf(stderr, "ERROR : %s: FILE NOT FOUND \n", "config.db");
        return RETURN_ERR;
    }
    while(fgets(buffer, sizeof(buffer),readfile))
    {
        printf("%s",buffer);
        memset(buffer,0,sizeof(buffer));
    }
    fclose(readfile);

    return RETURN_OK;
}
