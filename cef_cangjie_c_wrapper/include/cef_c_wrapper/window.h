#ifndef WINDOW_H
#define WINDOW_H

#include <string.h>

#include "capi/views/cef_browser_view_capi.h"
#include "capi/views/cef_window_capi.h"

#include "tools/log_util.h"
#include "tools/file_utils.h"
#include "logger.h"


void set_icon_png(cef_window_t *window, const char* file_path);
void set_position(cef_window_t *window, int x, int y);
void set_title(cef_window_t *window, const char* title);

#endif