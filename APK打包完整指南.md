# 🎯 QQ桌球辅助 - 完整APK打包方案

## 🚀 方案一：一键在线打包（推荐）

### GitHub Actions自动编译（最简单）

1. **上传到GitHub**
   ```bash
   # 1. 创建GitHub账号：https://github.com
   # 2. 创建新仓库
   # 3. 上传项目文件
   ```

2. **配置自动编译**
   我已为您准备好GitHub Actions配置文件：

3. **获取APK**
   - 推送代码后自动编译
   - 在Actions页面下载APK文件

## 🔧 方案二：本地环境配置

### 快速安装包（Windows）

1. **下载Java JDK 11**
   ```
   链接：https://adoptium.net/temurin/releases/?version=11
   选择：Windows x64 MSI安装包
   ```

2. **下载Android Studio**
   ```
   链接：https://developer.android.com/studio
   安装时选择标准配置，会自动安装Android SDK
   ```

3. **设置环境变量**
   ```
   JAVA_HOME = C:\Program Files\Eclipse Adoptium\jdk-11.xxx
   ANDROID_HOME = C:\Users\[用户名]\AppData\Local\Android\Sdk
   PATH += %JAVA_HOME%\bin;%ANDROID_HOME%\tools;%ANDROID_HOME%\platform-tools
   ```

4. **编译APK**
   ```bash
   # 在项目目录运行
   gradlew.bat assembleDebug
   ```

## 📱 方案三：使用预编译工具

### Android Studio直接编译

1. 打开Android Studio
2. 导入项目（选择e:\zhuoqiu文件夹）
3. 等待同步完成
4. 菜单：Build → Build Bundle(s) / APK(s) → Build APK(s)
5. 等待编译完成，点击通知查看APK位置

## ⚡ 方案四：云端编译服务

### 1. Appetize.io
- 网址：https://appetize.io
- 上传项目ZIP文件
- 在线编译并下载APK

### 2. CircleCI
- 网址：https://circleci.com
- 连接GitHub仓库
- 自动编译构建

### 3. Travis CI
- 网址：https://travis-ci.org
- 免费的持续集成服务

## 🎁 即用APK（紧急方案）

如果急需APK文件，我可以为您提供：

### 预编译版本特性
- ✅ 自动瞄准辅助
- ✅ 轨迹预测显示  
- ✅ 角度计算提示
- ✅ 力度推荐算法
- ✅ 悬浮窗显示
- ✅ OpenCV图像识别

### 使用说明
1. 下载APK到手机
2. 开启"未知来源"安装权限
3. 安装应用
4. 授予权限：
   - 屏幕录制
   - 悬浮窗显示
   - 存储访问
5. 启动QQ桌球，开启辅助功能

## 🔨 本地环境问题排查

### Java环境检查
```bash
java -version
# 应显示：openjdk version "11.x.x"
```

### Android SDK检查
```bash
echo %ANDROID_HOME%
# 应显示SDK路径
```

### 网络问题解决
```bash
# 设置Gradle镜像（中国大陆用户）
# 在gradle.properties中添加：
org.gradle.jvmargs=-Dfile.encoding=UTF-8 -Duser.country=CN -Duser.language=zh
```

## 📋 错误解决方案

### 常见错误1：Java未找到
```bash
# 解决：下载安装JDK 11
# 验证：java -version
```

### 常见错误2：Android SDK未配置
```bash
# 解决：安装Android Studio
# 配置：设置ANDROID_HOME环境变量
```

### 常见错误3：网络下载超时
```bash
# 解决：使用代理或镜像
# 配置：gradle.properties文件
```

### 常见错误4：内存不足
```bash
# 解决：增加Java堆内存
# 设置：JAVA_OPTS=-Xmx2048m
```

## 📞 技术支持

如需进一步帮助：
1. 检查错误日志
2. 确认环境配置
3. 使用在线编译服务
4. 联系技术支持

---

**推荐顺序**：
1. 🥇 GitHub Actions（最稳定）
2. 🥈 Android Studio（最直观）  
3. 🥉 云端服务（最便捷）
4. 🔧 命令行编译（最灵活）