cmake_minimum_required(VERSION 3.20)
project(cef_c_cangjie_base_capi)

# 设置C标准为C11
set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
# 设置c++ 标标准
# set(CMAKE_CXX_STANDARD 17)
# set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CEF_TARGET cef_c_cangjie_base_capi)
set(LIB_TARGET cef_c_wrapper)

# 使用MT（多线程静态版本）运行时库（对于MSVC编译器）
if(MSVC)
    add_compile_options("/MT")
endif()

# 包含头文件目录
include_directories(
    ${PROJECT_SOURCE_DIR}
    ${PROJECT_SOURCE_DIR}/include
    ${PROJECT_SOURCE_DIR}/include/cef_c_wrapper
)

# 指定库文件路径
set(CEF_LIB_DIR ${CMAKE_SOURCE_DIR}/../lib/cef)


# 源代码文件分组
file(GLOB SRC_MAIN_FILES ${PROJECT_SOURCE_DIR}/src/main.c) # 主函数文件
file(GLOB SRC_WRAPPER_FILES
    ${PROJECT_SOURCE_DIR}/src/cef_c_wrapper/*.c
    ${PROJECT_SOURCE_DIR}/src/cef_c_wrapper/tools/*.c
    ${PROJECT_SOURCE_DIR}/src/cef_c_wrapper/ipc/*.c
)
file(GLOB SRC_DLL_FILES
    ${PROJECT_SOURCE_DIR}/src/cef_c_wrapper/*.c
    ${PROJECT_SOURCE_DIR}/src/cef_c_wrapper/tools/*.c
    ${PROJECT_SOURCE_DIR}/src/cef_c_wrapper/ipc/*.c
)

set(SRC_FILE)
list(APPEND SRC_FILE ${SRC_MAIN_FILES})
list(APPEND SRC_FILE ${SRC_WRAPPER_FILES})
# 添加可执行文件或者库目录
add_executable(${CEF_TARGET} ${SRC_FILE})

# 添加DLL库（库目标构建）
add_library(${LIB_TARGET} SHARED ${SRC_DLL_FILES})

# 链接cef和其他依赖库
target_link_libraries(${CEF_TARGET} 
            ${CEF_LIB_DIR}/libcef.lib
)

target_link_libraries(${LIB_TARGET}
    ${CEF_LIB_DIR}/libcef.lib
)

# 拷贝resoureces 文件
file(COPY ${PROJECT_SOURCE_DIR}/../resources/cef/locales DESTINATION ${PROJECT_BINARY_DIR})
file(COPY ${PROJECT_SOURCE_DIR}/../resources/cef/chrome_100_percent.pak DESTINATION ${PROJECT_BINARY_DIR})
file(COPY ${PROJECT_SOURCE_DIR}/../resources/cef/chrome_200_percent.pak DESTINATION ${PROJECT_BINARY_DIR})
file(COPY ${PROJECT_SOURCE_DIR}/../resources/cef/icudtl.dat DESTINATION ${PROJECT_BINARY_DIR})
file(COPY ${PROJECT_SOURCE_DIR}/../resources/cef/resources.pak DESTINATION ${PROJECT_BINARY_DIR})
file(COPY ${PROJECT_SOURCE_DIR}/../resources/html DESTINATION ${PROJECT_BINARY_DIR})
file(COPY ${PROJECT_SOURCE_DIR}/../resources/icon DESTINATION ${PROJECT_BINARY_DIR})

# 获取 lib/cef 目录下的所有文件
file(GLOB CEF_FILES ${PROJECT_SOURCE_DIR}/../lib/cef/*)

# 遍历文件列表并复制它们
foreach(FILE ${CEF_FILES})
  file(COPY ${FILE} DESTINATION ${PROJECT_BINARY_DIR})
endforeach()

#
# Windows configuration.
#
if("${CMAKE_SYSTEM_NAME}" STREQUAL "Windows")
    
endif()