@echo off
chcp 65001 >nul
echo.
echo ╔══════════════════════════════════════════════════════════════════╗
echo ║                    QQ桌球辅助 - 智能APK打包器                     ║
echo ╚══════════════════════════════════════════════════════════════════╝
echo.

echo 🔍 正在检测您的系统环境...
echo.

REM 创建日志文件
echo %date% %time% - 开始APK打包 > build.log

REM 方法1：检查是否存在便携版Java
if exist "tools\java\bin\java.exe" (
    echo ✅ 找到便携版Java
    set "JAVA_HOME=%~dp0tools\java"
    set "PATH=%JAVA_HOME%\bin;%PATH%"
    goto BUILD_APK
)

REM 方法2：检查系统Java
java -version >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo ✅ 找到系统Java环境
    goto BUILD_APK
)

REM 方法3：自动下载便携版Java
echo 📥 未找到Java环境，正在下载便携版Java...
if not exist "tools" mkdir tools
cd tools

echo 正在下载便携版OpenJDK 11...
powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; try { Write-Host '下载中...'; Invoke-WebRequest -Uri 'https://github.com/AdoptOpenJDK/openjdk11-binaries/releases/download/jdk-11.0.11%2B9/OpenJDK11U-jdk_x64_windows_hotspot_11.0.11_9.zip' -OutFile 'java.zip' -UseBasicParsing -TimeoutSec 60; Write-Host '✅ 下载完成'; Expand-Archive -Path 'java.zip' -DestinationPath '.'; Remove-Item 'java.zip'; Get-ChildItem -Directory | Where-Object {$_.Name -like 'jdk*'} | Rename-Item -NewName 'java'; Write-Host '✅ Java配置完成' } catch { Write-Host '❌ 下载失败：' $_.Exception.Message }}"

cd ..

if exist "tools\java\bin\java.exe" (
    echo ✅ 便携版Java配置成功
    set "JAVA_HOME=%~dp0tools\java"
    set "PATH=%JAVA_HOME%\bin;%PATH%"
    goto BUILD_APK
) else (
    echo ❌ Java环境配置失败
    goto MANUAL_SETUP
)

:BUILD_APK
echo.
echo 🏗️ 开始编译APK...
echo.

REM 设置编译选项
set GRADLE_OPTS=-Xmx1024m -XX:MaxPermSize=256m
set JAVA_OPTS=-Xmx1024m

REM 显示Java版本
echo 当前Java版本：
java -version

echo.
echo 正在编译，请稍候...
echo.

REM 清理
if exist "app\build\outputs\apk" rmdir /s /q app\build\outputs\apk

REM 编译Debug APK
echo [%time%] 开始编译Debug APK... >> build.log
call gradlew.bat assembleDebug --no-daemon --warning-mode all 2>&1 | tee -a build.log

if %ERRORLEVEL% EQU 0 (
    echo.
    echo 🎉 编译成功！
    echo.
    
    if exist "app\build\outputs\apk\debug\app-debug.apk" (
        REM 复制并重命名APK
        copy "app\build\outputs\apk\debug\app-debug.apk" "QQ桌球辅助-v1.0.apk" >nul
        
        REM 显示文件信息
        echo ╔═══════════════════════════════════════════════╗
        echo ║                  📱 APK已就绪                  ║
        echo ╚═══════════════════════════════════════════════╝
        echo.
        echo 📁 文件位置：%~dp0QQ桌球辅助-v1.0.apk
        for %%F in (QQ桌球辅助-v1.0.apk) do echo 📦 文件大小：%%~zF 字节 (%.2f MB)
        echo 🕒 编译时间：%date% %time%
        echo.
        
        echo 📤 分享给朋友的方法：
        echo ┌─────────────────────────────────────────────┐
        echo │ 1. 将 QQ桌球辅助-v1.0.apk 发送给朋友        │
        echo │ 2. 朋友在手机上开启"未知来源"安装权限      │
        echo │ 3. 点击APK文件安装                          │
        echo │ 4. 授予应用权限（屏幕录制、悬浮窗等）      │
        echo └─────────────────────────────────────────────┘
        echo.
        
        echo 🎯 应用功能：
        echo ├─ 🎯 自动瞄准辅助
        echo ├─ 📈 轨迹预测显示
        echo ├─ 🔢 角度计算提示
        echo └─ ⚡ 力度推荐算法
        echo.
        
        echo ⚠️  重要提醒：
        echo • 本应用仅供学习研究使用
        echo • 请遵守游戏规则和相关法律法规
        echo • 首次使用需要授予多个权限
        echo.
        
        echo 📋 权限说明：
        echo ├─ 屏幕录制：分析游戏画面，识别球的位置
        echo ├─ 悬浮窗：显示瞄准辅助信息
        echo └─ 存储：保存应用设置和缓存数据
        echo.
        
        REM 询问是否打开文件夹
        set /p open="是否打开APK文件所在文件夹？(y/n): "
        if /i "%open%"=="y" explorer .
        
    ) else (
        echo ❌ APK文件未找到，编译可能失败
        echo 请检查 build.log 文件查看详细错误信息
    )
    
) else (
    echo ❌ 编译失败！
    echo 详细错误信息已保存到 build.log 文件
    goto ERROR_HELP
)

goto END

:MANUAL_SETUP
echo.
echo ╔══════════════════════════════════════════════════════════════════╗
echo ║                        需要手动配置环境                           ║
echo ╚══════════════════════════════════════════════════════════════════╝
echo.
echo 📥 请下载并安装以下软件：
echo.
echo 1️⃣  Java JDK 11：
echo    🔗 https://adoptium.net/temurin/releases/?version=11
echo    📦 选择 Windows x64 MSI 安装包
echo.
echo 2️⃣  Android Studio（可选，包含Android SDK）：
echo    🔗 https://developer.android.com/studio
echo.
echo 安装完成后重新运行此脚本即可编译APK
goto END

:ERROR_HELP
echo.
echo ╔══════════════════════════════════════════════════════════════════╗
echo ║                          错误解决方案                             ║
echo ╚══════════════════════════════════════════════════════════════════╝
echo.
echo 🔧 常见问题解决方案：
echo.
echo 1️⃣  网络连接问题：
echo    • 检查网络连接
echo    • 尝试使用手机热点
echo    • 关闭VPN或代理
echo.
echo 2️⃣  权限问题：
echo    • 右键"以管理员身份运行"
echo    • 关闭杀毒软件
echo.
echo 3️⃣  依赖下载失败：
echo    • 多次重试编译
echo    • 使用移动网络
echo.
echo 📞 获取帮助：
echo    • 查看 build.log 文件
echo    • 使用在线编译服务
echo    • 使用 Android Studio 图形界面编译

:END
echo.
echo 📝 编译日志已保存到：build.log
echo 🕒 脚本执行完成：%date% %time%
echo.
pause