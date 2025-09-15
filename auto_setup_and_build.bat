@echo off
chcp 65001 >nul
echo ====================================
echo   QQ桌球辅助 - 自动环境配置与打包
echo ====================================
echo.

echo 正在检查管理员权限...
net session >nul 2>&1
if %errorLevel% == 0 (
    echo ✅ 已获得管理员权限
) else (
    echo ❌ 需要管理员权限来安装软件
    echo 请右键点击此脚本，选择"以管理员身份运行"
    pause
    exit /b 1
)

echo.
echo 🔍 检查现有环境...

REM 检查Java
echo 检查Java环境：
java -version >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo ✅ Java已安装
    set JAVA_OK=1
) else (
    echo ❌ 未找到Java
    set JAVA_OK=0
)

REM 检查Android SDK
echo 检查Android SDK：
if exist "%ANDROID_HOME%\tools" (
    echo ✅ Android SDK已配置
    set SDK_OK=1
) else (
    echo ❌ Android SDK未配置
    set SDK_OK=0
)

echo.
echo 📥 开始自动安装必要组件...

REM 创建临时下载目录
if not exist "temp_downloads" mkdir temp_downloads
cd temp_downloads

REM 安装Chocolatey包管理器（如果未安装）
echo 检查Chocolatey包管理器...
where choco >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo 正在安装Chocolatey包管理器...
    powershell -Command "Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))"
    if %ERRORLEVEL% NEQ 0 (
        echo ❌ Chocolatey安装失败
        goto MANUAL_INSTALL
    )
    echo ✅ Chocolatey安装成功
    REM 刷新环境变量
    call refreshenv
) else (
    echo ✅ Chocolatey已安装
)

REM 安装Java JDK
if %JAVA_OK% EQU 0 (
    echo 正在安装OpenJDK 11...
    choco install openjdk11 -y
    if %ERRORLEVEL% EQU 0 (
        echo ✅ Java安装成功
        call refreshenv
    ) else (
        echo ⚠️ Java安装可能有问题，继续尝试...
    )
)

REM 安装Android Studio（包含SDK）
if %SDK_OK% EQU 0 (
    echo 正在安装Android Studio...
    choco install androidstudio -y
    if %ERRORLEVEL% EQU 0 (
        echo ✅ Android Studio安装成功
        echo 📝 请手动启动Android Studio完成SDK配置
        echo    启动后选择 "Standard" 安装类型
        call refreshenv
    ) else (
        echo ⚠️ Android Studio安装可能有问题
        goto MANUAL_INSTALL
    )
)

echo.
echo 🔧 配置环境变量...

REM 尝试自动检测Android SDK路径
set "SDK_PATH=%LOCALAPPDATA%\Android\Sdk"
if not exist "%SDK_PATH%" (
    set "SDK_PATH=%PROGRAMFILES%\Android\Android Studio\sdk"
)
if not exist "%SDK_PATH%" (
    set "SDK_PATH=%PROGRAMFILES(X86)%\Android\android-sdk"
)

if exist "%SDK_PATH%" (
    echo 找到Android SDK: %SDK_PATH%
    REM 设置用户环境变量
    setx ANDROID_HOME "%SDK_PATH%"
    setx PATH "%PATH%;%SDK_PATH%\tools;%SDK_PATH%\platform-tools"
    echo ✅ 环境变量配置完成
) else (
    echo ⚠️ 未能自动检测到Android SDK路径
    echo 请手动设置ANDROID_HOME环境变量
)

cd ..
rmdir /s /q temp_downloads

echo.
echo 🏗️ 开始编译APK...
echo.

REM 等待一下让环境变量生效
timeout /t 3 >nul

REM 创建gradle wrapper jar（如果不存在）
if not exist "gradle\wrapper\gradle-wrapper.jar" (
    echo 正在下载Gradle Wrapper...
    powershell -Command "Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-8.2-bin.zip' -OutFile 'gradle-8.2-bin.zip'"
    if exist "gradle-8.2-bin.zip" (
        powershell -Command "Expand-Archive -Path 'gradle-8.2-bin.zip' -DestinationPath '.'"
        copy "gradle-8.2\lib\gradle-wrapper.jar" "gradle\wrapper\"
        rmdir /s /q gradle-8.2
        del gradle-8.2-bin.zip
        echo ✅ Gradle Wrapper配置完成
    )
)

REM 尝试编译
echo 正在编译Debug APK...
call gradlew.bat assembleDebug

if %ERRORLEVEL% EQU 0 (
    echo.
    echo 🎉 编译成功！
    echo.
    echo APK文件位置：
    echo 📱 %~dp0app\build\outputs\apk\debug\app-debug.apk
    echo.
    echo 📤 您可以将此APK文件发送给朋友：
    dir app\build\outputs\apk\debug\*.apk 2>nul
    echo.
    echo 💡 安装方法：
    echo 1. 将APK文件传输到Android手机
    echo 2. 在手机上启用"未知来源"安装权限
    echo 3. 点击APK文件进行安装
    echo.
    pause
) else (
    echo ❌ 编译失败
    goto MANUAL_INSTALL
)

goto END

:MANUAL_INSTALL
echo.
echo ======================================
echo   自动安装遇到问题，请手动安装：
echo ======================================
echo.
echo 1. 安装Java JDK 11：
echo    https://adoptium.net/temurin/releases/?version=11
echo.
echo 2. 安装Android Studio：
echo    https://developer.android.com/studio
echo.
echo 3. 配置环境变量：
echo    ANDROID_HOME = Android SDK路径
echo    PATH += %%ANDROID_HOME%%\tools;%%ANDROID_HOME%%\platform-tools
echo.
echo 4. 重启命令提示符，运行：
echo    gradlew.bat assembleDebug
echo.
pause

:END
echo 脚本执行完成。