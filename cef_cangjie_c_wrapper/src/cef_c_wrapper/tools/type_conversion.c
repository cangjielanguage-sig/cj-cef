#include "tools/type_conversion.h"

#include <string.h>

int char_to_cef_string_utf16_t(const char* str, cef_string_utf16_t* cef_str) {
    return cef_string_utf8_to_utf16(str, strlen(str), cef_str);
}


