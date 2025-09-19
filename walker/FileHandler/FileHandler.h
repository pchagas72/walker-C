#include <stdint.h>
#include <dirent.h>
#include <stdio.h>
#include <string.h>
#include <sys/stat.h>
#include <stdlib.h>
#include "../encryption/encryption.h"

void walk(const char *rootPath, int option, unsigned char *key);
void checkDir(DIR *dir);
void infect(char *filePath, unsigned char *key);
void clean(char *filePath, unsigned char *key);
int checkFile(char *filePath);
