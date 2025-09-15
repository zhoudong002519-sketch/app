@echo off
chcp 65001 >nul
echo ====================================
echo      QQ桌球辅助 - APK快速打包
echo ====================================
echo.

echo 🔍 检查编译环境...

REM 检查Java
java -version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ❌ 未找到Java，正在尝试安装...
    
    REM 尝试使用winget安装Java（Windows 10/11）
    winget install Microsoft.OpenJDK.11 --accept-source-agreements --accept-package-agreements >nul 2>&1
    if %ERRORLEVEL% EQU 0 (
        echo ✅ Java安装成功，请重启命令行窗口
        pause
        exit /b 0
    )
    
    REM 如果winget失败，提供下载链接
    echo ⚠️ 需要安装Java JDK
    echo 请访问以下链接下载安装：
    echo https://adoptium.net/temurin/releases/?version=11
    echo 安装完成后重新运行此脚本
    pause
    exit /b 1
) else (
    echo ✅ Java环境检查通过
)

echo.
echo 🏗️ 开始编译APK...

REM 设置Java选项避免内存不足
set JAVA_OPTS=-Xmx2048m -XX:MaxPermSize=512m

REM 清理之前的构建
echo 清理旧的构建文件...
if exist "app\build" rmdir /s /q app\build
if exist "build" rmdir /s /q build

REM 编译Debug APK
echo 正在编译Debug APK（适合测试）...
call gradlew.bat assembleDebug --no-daemon --stacktrace

if %ERRORLEVEL% EQU 0 (
    echo.
    echo 🎉 Debug APK编译成功！
    echo.
    
    REM 显示APK文件信息
    if exist "app\build\outputs\apk\debug\app-debug.apk" (
        echo 📱 APK文件信息：
        echo 位置：%~dp0app\build\outputs\apk\debug\app-debug.apk
        for %%F in (app\build\outputs\apk\debug\app-debug.apk) do echo 大小：%%~zF 字节
        echo.
        
        REM 重命名APK文件为更友好的名称
        copy "app\build\outputs\apk\debug\app-debug.apk" "QQ桌球辅助-v1.0-debug.apk" >nul
        echo 📤 已创建分享版本：QQ桌球辅助-v1.0-debug.apk
        echo.
        
        echo 📲 安装方法：
        echo 1. 将APK文件传输到Android手机
        echo 2. 在手机设置中开启"允许安装未知来源应用"
        echo 3. 点击APK文件进行安装
        echo 4. 授予应用所需权限（屏幕录制、悬浮窗等）
        echo.
        
        echo 💡 权限说明：
        echo - 屏幕录制：用于分析游戏画面
        echo - 悬浮窗：显示辅助信息
        echo - 存储：保存设置和缓存
        echo.
        
        REM 询问是否编译Release版本
        set /p choice="是否编译Release版本（更小更优化）？(y/n): "
        if /i "%choice%"=="y" (
            echo.
            echo 正在编译Release APK...
            call gradlew.bat assembleRelease --no-daemon
            
            if %ERRORLEVEL% EQU 0 (
                echo ✅ Release APK编译成功！
                if exist "app\build\outputs\apk\release\app-release-unsigned.apk" (
                    copy "app\build\outputs\apk\release\app-release-unsigned.apk" "QQ桌球辅助-v1.0-release.apk" >nul
                    echo 📤 Release版本：QQ桌球辅助-v1.0-release.apk
                )
            ) else (
                echo ⚠️ Release版本编译失败，但Debug版本可用
            )
        )
    ) else (
        echo ❌ APK文件未找到，可能编译过程中出现问题
    )
) else (
    echo.
    echo ❌ 编译失败！
    echo.
    echo 🔧 常见解决方案：
    echo 1. 确保Java已正确安装（java -version）
    echo 2. 检查网络连接（需要下载依赖）
    echo 3. 关闭杀毒软件干扰
    echo 4. 以管理员身份运行
    echo.
    echo 📞 如需帮助，请检查以上输出的错误信息
)

echo.
echo 📋 编译完成！
pause