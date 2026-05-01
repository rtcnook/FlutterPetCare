# FlutterPetCare 项目上下文

更新时间：2026-05-01

这个文件用于给后续开发者或 AI 快速恢复上下文，了解项目的架构、设计规范以及常用命令。

## 🎯 项目背景与目标

本项目是宠物护理应用（泡泡爪爪）的全新 Flutter 跨平台重构版，其核心业务逻辑与界面参考了早期的 React Native (`RNpet_care`) 版本。
目标是实现一套代码在**全平台（移动、Web、桌面平台）**顺畅运行，不再区分不同的端（如原先游离的 HarmonyOS / RN Android 分支）。

> **关于 HarmonyOS 适配的特别说明**：
> 当前项目环境为标准的 Google Flutter SDK，暂不包含鸿蒙平台工程。如需适配鸿蒙应用，需将系统的 Flutter 环境变量切换为 **OpenHarmony 社区版 Flutter SDK (flutter-ohos)**，然后在项目根目录下运行 `flutter create --platforms ohos .` 生成对应工程。

## 📁 核心目录结构

```text
FlutterPetCare/
├── assets/                 静态资源
│   └── images/             各平台共用的图片资源（从原 RN 项目迁移）
├── lib/
│   ├── data/               静态数据层
│   │   └── home_data.dart  服务、套餐、门店环境与照片等配置项
│   ├── screens/            页面层
│   │   ├── home_screen.dart     首页（包含特色服务、套餐概览、自动轮播门店环境）
│   │   └── services_screen.dart 全部服务与套餐列表页
│   └── main.dart           入口文件，全局主题配置
├── test/
│   └── widget_test.dart    基础组件测试用例
└── pubspec.yaml            项目配置文件，资产在此处声明
```

## 🎨 UI & 样式规范

1. **主题色设定：**
   项目主要应用了暖色调来呈现宠物场景的亲和力。
   - 主色调 (SeedColor & AppBar): 橙色 `Color(0xFFFFA726)`
   - 页面背景底色: 柔和暖白 `Color(0xFFFFF8F0)`
   - 所有页面通过 `ThemeData(useMaterial3: true)` 进行统一样式接管。

2. **跨平台兼容与适配建议：**
   - 不再依赖 `Platform.OS` 分支逻辑来分别处理安全区，推荐使用 Flutter 自带的 `SafeArea` 与标准 `Scaffold`。
   - 图片统一通过 `Image.asset(..., errorBuilder: ...)` 来包裹，保障当素材缺失或加载错误时，界面上会平滑展示占位色块与图标，防止 Web/Desktop 下抛出红屏。

3. **API 使用约束：**
   - **废弃说明**：在设置颜色透明度时，不要使用 `.withOpacity(...)`，该方法已被 Flutter 废弃（会产生精度丢失问题）。请统一使用最新的 `.withValues(alpha: ...)`，如 `Colors.black.withValues(alpha: 0.5)`。

## 🚀 常用开发命令

**启动项目（全平台）：**
```bash
# 查看当前所有可连结和运行的设备/平台
flutter devices

# 1. 启动 Windows 桌面应用（本地快速验证体验推荐）
flutter run -d windows

# 2. 启动 macOS 桌面应用 (需在 macOS 系统中执行)
flutter run -d macos

# 3. 启动 Linux 桌面应用 (需在 Linux 系统中执行)
flutter run -d linux

# 4. 启动 Web 浏览器（Chrome）版本
flutter run -d chrome

# 5. 启动 Web 浏览器（Edge）版本
flutter run -d edge

# 6. 启动 Android 模拟器或真机
flutter run -d android

# 7. 启动 iOS 模拟器或真机 (需在 macOS 系统中执行)
flutter run -d ios

# 8. 默认启动 (若连接多个设备，终端会提示输入序号选择)
flutter run
```

**项目检查与测试：**
```bash
# 执行代码静态分析，检查是否有语法或废弃 API 使用问题
flutter analyze

# 执行组件测试
flutter test
```

## 📝 历史开发里程碑

- **2026-05-01**：使用 Flutter 3.x 创建全平台基础框架。完成从 RN 项目中剥离迁移数据与图片资源，并完整复刻了 `HomeScreen` 与 `ServicesScreen`。修复了默认组件测试与透明度 API 的过期告警。引入 `LayoutBuilder` 和 `ConstrainedBox` 为大屏（Web/桌面端）进行了响应式布局适配。

## 💡 后续维护建议

1. **状态管理**：目前数据 (`home_data.dart`) 都是静态的。如果后续增加登录、宠物档案、预约表单等复杂的交互功能，建议引入轻量级状态管理库，如 `Provider` 或 `Riverpod`。
