#ifndef COMMAND_LINE_UTILS_H
#define COMMAND_LINE_UTILS_h

#include <stdlib.h>
#include <tchar.h>

#include "capi/cef_command_line_capi.h"

#include "tools/log_util.h"
#include "logger.h"

// 创建命令行结构
cef_command_line_t *command_line_create_t();

// 初始化
void command_line_init_t(cef_command_line_t *self, int argc, char *argv[]);

// 判断进程类型
// mian 0
// redderer 1
// 其他 2
int hash_process(cef_command_line_t *self);

#endif