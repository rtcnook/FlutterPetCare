# FlutterPetCare (泡泡爪爪)

本项目是宠物护理应用（泡泡爪爪）的跨平台全新重构版本，采用 **Flutter 3.x** 构建。

项目初衷是将原有的 React Native (RNPetCare) 各个端（iOS, Android, HarmonyOS, Web）整合进一个统一的代码库中，实现一套代码**全平台部署**。

## 平台支持
目前项目原生支持以下平台：
- Android
- iOS
- Web (Chrome / Edge 等现代浏览器)
- Windows (Desktop)
- macOS (Desktop)
- Linux (Desktop)

### 关于 HarmonyOS 的说明
当前仓库基于 Google 官方的标准 Flutter SDK。
如果您需要运行鸿蒙 (HarmonyOS / OpenHarmony) 版本，请切换系统的 Flutter 环境变量到 [OpenHarmony 社区版 Flutter SDK (flutter-ohos)](https://gitee.com/openharmony-sig/flutter_flutter)，并在项目根目录运行以下命令以生成 `ohos` 平台代码：
```bash
flutter create --platforms ohos .
```

## 开发指引
详细的架构说明、UI设计规范和历史修改记录，请查阅 `PROJECT_CONTEXT.md` 文件。

### 运行方式
```bash
# 查看连接设备
flutter devices

# 运行到对应平台 (示例: windows)
flutter run -d windows
```
