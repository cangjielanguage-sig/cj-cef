#ifndef LOG_UTILS_H
#define LOG_UTILS_H

// format_output_log("info", __FILE__, __LINE__, __FUNCTION__, "renderer");

void print_log(const char* level, const char* scope_file, const char* scope_function, const char* format, ...);

void format_output_log(const char* level, const char* scope_file, int line, const char* scope_function, const char* format, ...);

#endif