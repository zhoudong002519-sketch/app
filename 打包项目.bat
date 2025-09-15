@echo off
chcp 65001 >nul
echo 📦 正在打包项目文件...

if not exist "发布包" mkdir 发布包

echo 创建项目压缩包...
powershell -Command "Compress-Archive -Path 'app','gradle','.github','*.gradle','gradlew*','*.md','*.bat' -DestinationPath '发布包\QQ桌球辅助-完整项目.zip' -Force"

if exist "发布包\QQ桌球辅助-完整项目.zip" (
    echo ✅ 项目打包完成！
    echo.
    echo 📁 打包文件位置：发布包\QQ桌球辅助-完整项目.zip
    echo.
    echo 📤 使用方法：
    echo 1. 上传到GitHub仓库
    echo 2. 或上传到在线编译服务
    echo 3. 自动编译生成APK
    echo.
    echo 包含内容：
    echo ├─ app\ (应用源代码)
    echo ├─ gradle\ (构建配置)  
    echo ├─ .github\ (GitHub Actions)
    echo ├─ *.gradle (项目配置)
    echo ├─ gradlew* (构建脚本)
    echo └─ *.md (说明文档)
    echo.
    
    for %%F in (发布包\QQ桌球辅助-完整项目.zip) do echo 📦 文件大小：%%~zF 字节
    
    echo.
    set /p open="是否打开发布包文件夹？(y/n): "
    if /i "%open%"=="y" explorer 发布包
    
) else (
    echo ❌ 打包失败
)

pause