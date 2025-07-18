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
set "MT_EXE=%ROOT_DIR%lib\win\mt.exe"
set "MANIFEST_FILE=app.manifest"
set "EXE_FILE=main.exe"                                                                                 :: 可执行程序目录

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

@REM :: 配置参数
@REM set MT_EXE="C:\software\VisualStudio2022\Shared\NuGetPackages\microsoft.windows.sdk.buildtools\10.0.22621.3233\bin\10.0.22621.0\x64\mt.exe"
@REM set MANIFEST_FILE="app.manifest"
@REM set EXE_FILE="main.exe"

:: 检查参数覆盖
if not "%~1"=="" set MT_EXE="%~1"
if not "%~2"=="" set MANIFEST_FILE="%~2"
if not "%~3"=="" set EXE_FILE="%~3"

:: 验证文件是否存在
if not exist %MT_EXE% (
    echo 错误: mt.exe 未找到
    echo 路径: %MT_EXE%
    goto :error
)

if not exist %MANIFEST_FILE% (
    echo 错误: 清单文件未找到
    echo 路径: %MANIFEST_FILE%
    goto :error
)

if not exist %EXE_FILE% (
    echo 错误: EXE 文件未找到
    echo 路径: %EXE_FILE%
    goto :error
)

:: 创建临时工作目录（避免路径问题）
set TEMP_DIR=%temp%\manifest_embed_%random%
mkdir "%TEMP_DIR%"
copy %MANIFEST_FILE% "%TEMP_DIR%\temp.manifest" >nul
copy %EXE_FILE% "%TEMP_DIR%\temp.exe" >nul

:: 执行清单嵌入
echo 正在嵌入清单到 EXE 文件...
echo 使用 mt.exe:    %MT_EXE%
echo 清单文件:     %MANIFEST_FILE%
echo 目标 EXE:      %EXE_FILE%
echo.

pushd "%TEMP_DIR%"
%MT_EXE% -manifest "temp.manifest" -outputresource:"temp.exe";#1
set ERR=%errorlevel%
popd

:: 检查结果并复制回原文件
if %ERR% equ 0 (
    copy /y "%TEMP_DIR%\temp.exe" %EXE_FILE% >nul
    echo 清单已成功嵌入到 %EXE_FILE%
    rmdir /s /q "%TEMP_DIR%"
    goto :end
)

:: 错误处理 - 显示详细错误信息
echo.
echo 错误: 清单嵌入失败 (错误码: %ERR%)
echo.
echo 可能原因:
echo 1. 清单文件格式错误
echo 2. EXE 文件被锁定或无写权限
echo 3. 系统资源不足
echo.

:: 验证清单文件格式
echo 验证清单文件格式...
findstr /C:"assembly" %MANIFEST_FILE% >nul
if %errorlevel% neq 0 (
    echo 错误: 清单文件缺少必需的 'assembly' 元素
)

:: 检查EXE文件是否可写
echo 检查 EXE 文件权限...
attrib %EXE_FILE%
echo 尝试创建测试文件...
echo test>test.tmp 2>nul
if exist test.tmp (
    del test.tmp
    echo 当前目录可写
) else (
    echo 错误: 当前目录不可写
)

:error
echo.
echo 嵌入失败! 请尝试以下解决方案:
echo 1. 关闭所有使用 %EXE_FILE% 的程序
echo 2. 以管理员身份运行此脚本
echo 3. 检查清单文件格式是否正确
echo 4. 将文件复制到简单路径(如 C:\) 再尝试
echo.
pause

:: 清理临时目录
if exist "%TEMP_DIR%" rmdir /s /q "%TEMP_DIR%"
exit /b 1

:end
echo 操作完成


:: 执行exe===============================================================
.\main.exe





pause
endlocal