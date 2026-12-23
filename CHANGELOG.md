# 更新日志（Changelog）

## Unreleased

### 修复
- iOS 补齐可运行的 App 入口：新增 `ios/YaoManager.xcodeproj` 与 `ios/YaoManagerApp/YaoManagerApp.swift`（`@main`），引用本地 Swift Package；把需 iOS 16+ 的 `LabeledContent` 换成 iOS 15 兼容的字段行。
- Android 补齐 Gradle Wrapper（`gradlew` / `gradlew.bat` / `gradle/wrapper/`），克隆后可直接 `./gradlew testDebugUnitTest assembleDebug`。
- CI 修正：Swift 工作流改为在 `ios/YaoManager` 跑 `swift test` 并用 `xcodebuild` 构建 iOS App；删除与本工程无关的 Jekyll 工作流，新增 Android 工作流（JDK 17 + SDK 36，跑单元测试并产出 Debug APK）。

## v2.0.0-scaffold (2026-12-23)

### 新增
- 初始化 **摇管理** iOS（SwiftUI，iOS 15+，SPM）与 Android（Kotlin，Jetpack Compose，SDK 21–36，Gradle Version Catalog）双端工程骨架。
- 实现三类登录方式（手机号 / 邮箱 / 微信）及未登录公开浏览模式。
- 完成三大核心业务模块视图与 Mock 数据层：
  - 配方知识库（公开配方浏览、分类检索、步骤与配比详情、备注举报占位）。
  - 仓库原料管理（批次录入、保质期自动状态计算：正常 / 临期 / 已过期，FEFO 排序）。
  - 效期贴与飞鹅云打印机绑定（SN 管理、标签预览、模拟打印任务队列与重试反馈）。
- 所有页面统一支持 `正常` / `加载中` / `空状态` / `错误并支持重试` 四种状态。
- 提供浅色 / 深色模式语义色板、动态字体支持与无障碍语义标签。
- 预置 Keychain（iOS）与 Keystore 封装接口（Android），提供隐私同意弹窗、数据导出与账号删除入口。
- 补充架构文档、统一 API 契约、飞鹅打印代理规范与商店上架素材清单。
