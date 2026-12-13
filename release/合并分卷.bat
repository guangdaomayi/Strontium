@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
cd /d "%~dp0"

echo ============================================
echo  Strontium 分卷合并工具
echo ============================================
echo.

if not exist "Strontium.exe.001" (
    echo [X] 没找到 Strontium.exe.001
    echo     请把本脚本和所有 .00x 分卷放在同一目录。
    pause
    exit /b 1
)

echo [1/2] 合并 Strontium.exe ...
copy /b "Strontium.exe.001"+"Strontium.exe.002"+"Strontium.exe.003" "Strontium.exe" >nul
if exist "Strontium.exe" (
    for %%A in ("Strontium.exe") do echo       OK  %%~zA 字节
) else (
    echo       [X] 合并失败
)

if exist "Strontium-Setup.exe.001" (
    echo [2/2] 合并 Strontium-Setup.exe ...
    copy /b "Strontium-Setup.exe.001"+"Strontium-Setup.exe.002"+"Strontium-Setup.exe.003" "Strontium-Setup.exe" >nul
    if exist "Strontium-Setup.exe" (
        for %%A in ("Strontium-Setup.exe") do echo       OK  %%~zA 字节
    ) else (
        echo       [X] 合并失败
    )
) else (
    echo [2/2] 跳过安装包（未找到分卷）
)

echo.
echo ============================================
echo  完成。双击 Strontium.exe 直接运行，
echo  或运行 Strontium-Setup.exe 安装。
echo ============================================
pause
