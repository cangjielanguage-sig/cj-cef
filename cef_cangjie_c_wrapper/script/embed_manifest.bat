@echo off
setlocal enabledelayedexpansion

:: 配置参数
set MT_EXE="C:\software\VisualStudio2022\Shared\NuGetPackages\microsoft.windows.sdk.buildtools\10.0.22621.3233\bin\10.0.22621.0\x64\mt.exe"
set MANIFEST_FILE="app.manifest"
set EXE_FILE="cef_c_cangjie_base_capi.exe"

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
endlocal