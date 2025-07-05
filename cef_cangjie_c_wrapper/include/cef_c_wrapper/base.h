#ifndef BASE_H
#define BASE_H

#include <stdio.h>

//只打印回调函数的第一次执行, 忽略后续的
#define DEBUG_CALLBACK(x) { \
    static int first_call = 1; \
    if (first_call == 1) { \
        first_call = 0; \
        printf(x); \
    } \
}


#endif