@echo off
setlocal enabledelayedexpansion

set "ROOT_DIR=%~dp0"            :: 脚本所在路径， 项目根路径
echo 项目路径: %ROOT_DIR%
set "TEST=%ROOT_DIR%test\"      :: 测试模块路径     
echo 测试模块路径: %TEST%

:: ==============================================
:: 配置区域：确保sourceCount与实际定义的源路径数量一致
:: ==============================================
:: 源路径数组（支持绝对/相对路径，避免空路径）
set "sources[0]=%ROOT_DIR%lib\cef"                                                                      :: cef 依赖资源路径
set "sources[1]=C:\software\Cangjie\cangjie-stdx-windows-x64-1.0.0.1\windows_x86_64_llvm\dynamic\stdx"  :: cangjie stdx 动态库路径
set "sources[2]=%ROOT_DIR%resources"                                                                    :: 应用资源路径(js, css, html,图片等)所在路径
:: 数组长度（必须与上面的元素数量完全一致，此处为3个元素）
set "sourceCount=3"

:: 目标目录（支持绝对/相对路径）
set "destDir=%TEST%target\release\bin"                                                                  :: 可执行程序所在目录       
echo 目标路径： %destDir%


:: 配置参数
set "MT_EXE=%ROOT_DIR%lib\win\embed_manifest.exe"
set "MANIFEST_FILE=app.manifest"
set "EXE_FILE=main.exe"                                                                                 :: 可执行程序名称

:: 项目编译 =============================================================
cd %TEST%
cjpm build
cd %ROOT_DIR%

:: 项目打包配置===========================================================
:: 创建目标目录（支持绝对/相对路径）
if not exist "%destDir%" (
    echo 目标目录不存在，正在创建：%destDir%
    md "%destDir%" || (
        echo 错误：无法创建目标目录！请检查权限。
        pause
        exit /b 1
    )
)

:: 遍历源路径数组并复制
echo 开始批量复制，共 %sourceCount% 个源路径...
echo 当前工作目录（相对路径基准）：%cd%
echo.

for /l %%i in (0, 1, %sourceCount%-1) do (
    :: 获取当前源路径
    set "source=!sources[%%i]!"
    
    :: 检查源路径是否为空（避免处理空路径）
    if "!source!"=="" (
        echo 警告：源路径为空，跳过处理
        echo.
        goto continue_loop  :: 跳转到循环继续标签
    )

    :: 检查源路径是否存在
    if not exist "!source!" (
        echo 警告：源路径不存在，跳过处理：!source!
        echo.
        goto continue_loop  :: 跳转到循环继续标签
    )

    :: 显示当前处理的路径
    echo 正在处理：!source!
    echo 目标位置：%destDir%
    
    :: 执行复制
    xcopy "!source!\*" "%destDir%\*" /E /H /R /Y >nul 2>&1
    
    :: 检查复制结果
    if !errorlevel! equ 0 (
        echo 复制成功！
    ) else if !errorlevel! equ 1 (
        echo 复制完成：源路径为空，无文件需要复制。
    ) else (
        echo 警告：复制失败（错误码：!errorlevel!），可能原因：
        echo       - 源路径无读取权限
        echo       - 目标路径无写入权限
    )
    echo.
    
    :continue_loop  :: 循环继续标签
    rem 这个标签必须在for循环内部，确保只影响当前循环迭代
)

:: 输出目标目录完整路径
if "!destDir:~1,1!"==":" (
    set "fullDest=!destDir!"
) else (
    set "fullDest=%cd%\!destDir!"
)

echo 所有源路径处理完毕！
echo 目标目录（完整路径）：!fullDest!

:: 处理清单文件================================================================================================
cd %destDir%

%MT_EXE% %EXE_FILE% %MANIFEST_FILE%


echo 操作完成


:: 执行exe===============================================================
.\%EXE_FILE%





pause
endlocal