#ifndef UTILS_H
#define UTILS_H

#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <stdint.h>
#include <fcntl.h>

#ifdef _WIN32
#include <windows.h>
#include <wincrypt.h>
#endif


// 安全随机数生成器
uint32_t get_secure_random();


#endif