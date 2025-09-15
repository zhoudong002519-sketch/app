@echo off
chcp 65001 >nul
echo 正在下载Gradle Wrapper...

if not exist "gradle\wrapper" mkdir gradle\wrapper

echo 下载gradle-wrapper.jar...
powershell -Command "try { Invoke-WebRequest -Uri 'https://github.com/gradle/gradle/raw/v8.2.1/gradle/wrapper/gradle-wrapper.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar' -UseBasicParsing; Write-Host '✅ Gradle Wrapper下载成功' } catch { Write-Host '❌ 下载失败，尝试备用链接...' }"

if not exist "gradle\wrapper\gradle-wrapper.jar" (
    echo 尝试备用下载链接...
    powershell -Command "try { Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-8.2-wrapper.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar' -UseBasicParsing; Write-Host '✅ 备用链接下载成功' } catch { Write-Host '❌ 备用链接也失败' }"
)

if exist "gradle\wrapper\gradle-wrapper.jar" (
    echo ✅ Gradle Wrapper准备完成
    echo 文件大小：
    dir gradle\wrapper\gradle-wrapper.jar
) else (
    echo ❌ Gradle Wrapper下载失败
    echo 请检查网络连接或手动下载
)

pause