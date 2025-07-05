#ifndef BROWSER_VIEW_H
#define BROWSER_VIEW_H

#include <stdio.h>

#include "capi/views/cef_browser_view_capi.h"
#include "capi/cef_scheme_capi.h"

#include "http_scheme_factory.h"
#include "tools/log_util.h"
#include "logger.h"

/**
 * 加载url
 */
void browser_load_url(cef_browser_view_t *browser_view, char *url);

/**
 * 加载本地html,
 * 路径相对于exe文件所在目录
 * 使用前需要调用register_scheme_http注册协议
 */
void browser_load_file(cef_browser_view_t *browser_view, const char *html);






#endif