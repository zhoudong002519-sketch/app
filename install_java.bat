@echo off
chcp 65001 >nul
echo 正在自动安装Java JDK 11...
echo.

REM 检查是否已安装Java
java -version >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo ✅ Java已安装
    java -version
    pause
    exit /b 0
)

echo 📥 下载OpenJDK 11...

REM 创建临时目录
if not exist "temp" mkdir temp
cd temp

echo 正在下载OpenJDK 11安装包...
powershell -Command "try { Invoke-WebRequest -Uri 'https://github.com/adoptium/temurin11-binaries/releases/download/jdk-11.0.20.1%2B1/OpenJDK11U-jdk_x64_windows_hotspot_11.0.20.1_1.msi' -OutFile 'openjdk11.msi' -UseBasicParsing; Write-Host '✅ 下载完成' } catch { Write-Host '❌ 下载失败' }"

if exist "openjdk11.msi" (
    echo ✅ 下载成功，开始安装...
    echo 请在弹出的安装向导中点击"下一步"完成安装
    
    REM 静默安装Java
    msiexec /i openjdk11.msi /quiet /norestart
    
    if %ERRORLEVEL% EQU 0 (
        echo ✅ Java安装完成！
        
        REM 设置JAVA_HOME环境变量
        for /f "tokens=2*" %%a in ('reg query "HKLM\SOFTWARE\JavaSoft\JDK\11" /v JavaHome 2^>nul') do set JAVA_HOME=%%b
        if defined JAVA_HOME (
            setx JAVA_HOME "%JAVA_HOME%" /M >nul 2>&1
            setx PATH "%PATH%;%JAVA_HOME%\bin" /M >nul 2>&1
            echo ✅ 环境变量配置完成
        )
        
        echo.
        echo 🔄 请重启命令提示符或重新打开一个新的命令行窗口
        echo 然后运行 build_apk.bat 开始编译APK
        
    ) else (
        echo ❌ 安装失败，请手动安装
        echo 安装包位置：%~dp0temp\openjdk11.msi
    )
) else (
    echo ❌ 下载失败，请手动下载安装
    echo 下载地址：https://adoptium.net/temurin/releases/?version=11
)

cd ..
REM rmdir /s /q temp

echo.
pause