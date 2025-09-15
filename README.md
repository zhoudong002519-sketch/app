# QQ桌球辅助程序

一个专为Android手机上的QQ桌球游戏设计的智能辅助工具，提供自动瞄准、轨迹预测、角度提示和力度计算等功能。

## 主要功能

### 🎯 自动瞄准辅助
- 智能识别主球和目标球位置
- 自动计算最佳击球角度
- 实时显示瞄准线和击球点

### 📈 轨迹预测
- 基于物理引擎的精确轨迹计算
- 考虑摩擦力、碰撞和反弹
- 可视化显示球的运动路径

### 🔢 角度提示
- 精确的角度计算（度数显示）
- 直观的角度指示器
- 实时角度调整建议

### ⚡ 力度计算
- 基于距离和障碍物的智能力度推荐
- 百分比显示力度大小
- 考虑台面摩擦和球桌物理特性

## 技术特点

### 🖼️ 高级图像处理
- 使用OpenCV进行球类识别
- 支持多种球类颜色检测
- HSV色彩空间精确匹配

### 🧮 物理引擎
- 真实的桌球物理模拟
- 弹性碰撞计算
- 摩擦力和阻力模型

### 📱 用户界面
- 透明悬浮窗显示
- 不影响游戏操作
- 直观的信息面板

## 安装要求

### 系统要求
- Android 7.0 (API 24) 或更高版本
- 屏幕截图权限
- 悬浮窗权限
- 存储权限

### 硬件要求
- 至少2GB内存
- 支持OpenGL ES 2.0
- 摄像头（用于图像处理）

## 使用步骤

### 1. 安装应用
```bash
# 编译APK
./gradlew assembleDebug

# 安装到设备
adb install app/build/outputs/apk/debug/app-debug.apk
```

### 2. 授予权限
1. 打开应用
2. 点击"启动辅助服务"
3. 授予以下权限：
   - 屏幕录制权限
   - 悬浮窗权限
   - 存储权限

### 3. 配置功能
在主界面中可以开启/关闭以下功能：
- ✅ 自动球类检测
- ✅ 轨迹预测
- ✅ 瞄准辅助
- ✅ 力度计算

### 4. 开始游戏
1. 启动QQ桌球游戏
2. 辅助信息将显示在悬浮窗中
3. 根据提示进行击球

## 功能说明

### 悬浮窗信息面板
- **角度**: 显示建议的击球角度（度）
- **力度**: 显示建议的击球力度（百分比）
- **成功率**: 显示当前击球方案的成功概率
- **时间**: 显示预计的击球时间

### 可视化辅助
- **红色虚线**: 预测的球运动轨迹
- **白色虚线**: 从主球到击球点的瞄准线
- **黄色圆圈**: 建议的击球点位置
- **彩色圆点**: 检测到的各个球的位置

## 核心算法

### 球类检测算法
```kotlin
// 使用HoughCircles检测圆形球体
val circles = detectCircles(image, minRadius = 15, maxRadius = 50)

// 根据颜色特征分类球的类型
val ballType = classifyBallByColor(ball, targetColor, tolerance)
```

### 物理计算引擎
```kotlin
// 计算最佳击球方案
val shotCalculation = physics.calculateOptimalShot(
    cueBall = cueBall,
    targetBall = targetBall, 
    targetPocket = nearestPocket,
    obstacles = otherBalls
)
```

### 轨迹预测算法
```kotlin
// 模拟球的运动轨迹
val trajectory = simulateTrajectory(
    ball = ball,
    angle = shotAngle,
    power = requiredPower,
    obstacles = obstacles
)
```

## 项目结构

```
app/src/main/java/com/qqbilliards/assistant/
├── MainActivity.kt                 # 主界面活动
├── core/
│   └── BilliardsAssistant.kt      # 核心辅助引擎
├── detection/
│   └── BallDetector.kt            # 球类检测器
├── physics/
│   └── BilliardsPhysics.kt        # 物理计算引擎
├── service/
│   ├── ScreenCaptureService.kt    # 屏幕截图服务
│   ├── OverlayService.kt          # 悬浮窗服务
│   └── BilliardsAccessibilityService.kt # 无障碍服务
└── utils/
    └── ImageProcessingUtils.kt     # 图像处理工具
```

## 依赖库

- **OpenCV 4.8.0**: 图像处理和计算机视觉
- **Kotlin Coroutines**: 异步编程
- **Android Jetpack**: 现代Android开发组件

## 注意事项

### ⚠️ 使用须知
1. 本程序仅供学习和研究目的
2. 请遵守游戏规则和相关法律法规
3. 不建议在正式比赛中使用

### 🔧 性能优化
- 图像处理采用后台线程，不影响UI响应
- 智能缓存机制减少重复计算
- 自适应检测频率降低CPU占用

### 🐛 故障排除
如果遇到问题，请检查：
1. 是否授予了所有必需权限
2. 设备性能是否满足要求
3. QQ桌球游戏版本是否兼容

## 开发团队

- 图像处理算法: OpenCV集成
- 物理引擎: 桌球物理建模
- UI设计: Material Design
- 性能优化: 多线程优化

## 版本历史

### v1.0.0 (当前版本)
- ✅ 基础球类检测功能
- ✅ 物理引擎轨迹预测
- ✅ 悬浮窗界面显示
- ✅ 自动瞄准辅助

## 许可证

本项目采用MIT许可证 - 详见LICENSE文件

---

**免责声明**: 本软件仅供学习研究使用，开发者不对使用本软件造成的任何后果承担责任。使用时请遵守相关法律法规和游戏规则。