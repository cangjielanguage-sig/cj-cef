#ifndef OTHER_APP_H
#define OTHER_APP_H

#include "capi/cef_app_capi.h"

// 其他进程
typedef struct _other_app {
    cef_app_t cef_app;
} other_app;


other_app *other_app_create_t();

#endif