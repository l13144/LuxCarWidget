# LuxCar 豪车助手

自制的豪车状态桌面小组件 App（SwiftUI + WidgetKit），数据为**模拟演示数据**，与任何汽车厂商无关。

## 功能

- 深色豪车风车况卡片：总续航、油量、电量、四轮胎压、门锁状态、车内温度
- 桌面中尺寸小组件，数据每 30 分钟按时间确定性变化（油量缓慢下降等）
- App 内预览 + 四种品牌风格切换（奔驰/宝马/保时捷/奥迪）

## 结构

```
project.yml              # XcodeGen 工程定义
Shared/                  # App 与小组件共用：数据模型 + 卡片视图
LuxCar/                  # 主 App（预览与使用说明）
CarWidget/               # WidgetKit 小组件扩展
.github/workflows/       # GitHub Actions 云端构建未签名 IPA
```

## 构建

有 Mac：
```bash
brew install xcodegen && xcodegen generate
open LuxCar.xcodeproj    # Xcode 里签名运行
```

无 Mac：推送到 GitHub 后运行 `.github/workflows/build-ipa.yml`，在 Artifacts 下载 `LuxCar-unsigned.ipa`，重签后安装（iOS 16.0+）。
