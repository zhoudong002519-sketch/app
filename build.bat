@echo off
echo 正在编译QQ桌球辅助程序...

REM 检查是否安装了Android SDK
if not exist "%ANDROID_HOME%" (
    echo 错误: 未找到Android SDK，请设置ANDROID_HOME环境变量
    pause
    exit /b 1
)

REM 清理项目
echo 清理项目...
call gradlew clean

REM 编译Debug版本
echo 编译Debug APK...
call gradlew assembleDebug

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ✅ 编译成功！
    echo APK文件位置: app\build\outputs\apk\debug\app-debug.apk
    echo.
    echo 安装命令: adb install app\build\outputs\apk\debug\app-debug.apk
) else (
    echo.
    echo ❌ 编译失败，请检查错误信息
)

pause