# AudioWaveform

[English](README.md) | [中文](README_CN.md)

一个 iOS 音频波形可视化动画组件，支持多种动画风格和高度可配置的外观。

## 功能特性

- **多种动画风格**：随机、自然（推荐）、平缓三种模式
- **高度可配置**：竖条数量、尺寸、颜色、间距、圆角
- **预设配置**：语音、音乐、紧凑三种预设
- **平滑动画**：基于 SnapKit 约束的流畅动画
- **简洁 API**：通过 `WaveformAnimatable` 协议控制启停
- **工厂方法**：快速创建常用配置

## 系统要求

- iOS 13.0+
- Swift 5.0+
- SnapKit 5.6+

## 安装

### Swift Package Manager

在 `Package.swift` 中添加：

```swift
dependencies: [
    .package(url: "https://github.com/tie-xue/AudioWaveform.git", from: "1.0.0")
]
```

或在 Xcode 中：File → Add Package Dependencies → 输入仓库 URL。

### CocoaPods

在 `Podfile` 中添加：

```ruby
pod 'AudioWaveform', '~> 1.0'
```

然后执行：

```bash
pod install
```

## 使用方法

### 基本用法

```swift
import AudioWaveform

// 使用默认配置创建
let waveform = AudioWaveformView()
view.addSubview(waveform)

// 设置约束
waveform.snp.makeConstraints { make in
    make.center.equalToSuperview()
    make.size.equalTo(CGSize(width: 40, height: 20))
}

// 开始动画
waveform.startAnimating()

// 停止动画
waveform.stopAnimating()
```

### 使用预设配置

```swift
// 语音优化（平滑自然的动画）
let voiceWaveform = AudioWaveformView(config: .voice)

// 音乐优化（动态，更多竖条）
let musicWaveform = AudioWaveformView(config: .music)

// 紧凑模式（适合小空间）
let compactWaveform = AudioWaveformView(config: .compact)
```

### 工厂方法

```swift
// 使用工厂方法快速创建
let voiceWave = AudioWaveformView.forVoice(color: .white)
let musicWave = AudioWaveformView.forMusic(color: .systemGreen)
let smallWave = AudioWaveformView.compact(color: .gray)
```

### 自定义配置

```swift
var config = AudioWaveformConfig()
config.barCount = 7
config.barWidth = 3
config.barSpacing = 2
config.barColor = .systemBlue
config.barCornerRadius = 1.5
config.minHeight = 4
config.maxHeight = 20
config.animationDuration = 0.2
config.updateFrequency = 0.15
config.animationStyle = .natural

let waveform = AudioWaveformView(config: config)
```

### 动画风格

```swift
// 随机：完全随机的竖条高度
config.animationStyle = .random

// 自然：模拟真实音频，有主角和配角竖条（推荐）
config.animationStyle = .natural

// 平缓：温和变化，适合语音场景
config.animationStyle = .gentle
```

### 运行时更新配置

```swift
// 运行时更新配置
var newConfig = AudioWaveformConfig.music
newConfig.barColor = .systemPink
waveform.updateConfig(newConfig)
```

## 配置选项

| 属性 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| `barCount` | `Int` | 5 | 竖条数量 |
| `barWidth` | `CGFloat` | 2 | 竖条宽度 |
| `barSpacing` | `CGFloat` | 2 | 竖条间距 |
| `barColor` | `UIColor` | .white | 竖条颜色 |
| `barCornerRadius` | `CGFloat` | 1 | 竖条圆角 |
| `minHeight` | `CGFloat` | 4 | 最小高度 |
| `maxHeight` | `CGFloat` | 16 | 最大高度 |
| `animationDuration` | `TimeInterval` | 0.35 | 动画过渡时长 |
| `updateFrequency` | `TimeInterval` | 0.35 | 高度更新频率 |
| `animationStyle` | `WaveformAnimationStyle` | .random | 动画风格 |

## 预设配置说明

| 预设 | 竖条数 | 风格 | 适用场景 |
|------|--------|------|----------|
| `.default` | 5 | random | 通用场景 |
| `.voice` | 5 | natural | 语音聊天、语音消息 |
| `.music` | 7 | natural | 音乐播放器、音频应用 |
| `.compact` | 3 | gentle | 小按钮、状态指示 |

## WaveformAnimatable 协议

AudioWaveformView 遵循 `WaveformAnimatable` 协议：

```swift
public protocol WaveformAnimatable: AnyObject {
    func startAnimating()
    func stopAnimating()
}
```

这允许你创建自定义波形实现或使用多态。

## 使用场景示例

### 音频播放按钮

```swift
class AudioPlayerButton: UIButton {
    private let waveform = AudioWaveformView.forMusic()

    func setPlaying(_ playing: Bool) {
        if playing {
            waveform.startAnimating()
        } else {
            waveform.stopAnimating()
        }
    }
}
```

### 录音状态指示器

```swift
let recordingIndicator = AudioWaveformView.forVoice(color: .systemRed)
// 开始录音时启动动画
recordingIndicator.startAnimating()
```

### 聊天语音消息

```swift
let voiceMessageWaveform = AudioWaveformView(config: .compact)
voiceMessageWaveform.updateConfig(AudioWaveformConfig(
    barCount: 4,
    barColor: .white,
    maxHeight: 12,
    animationStyle: .gentle
))
```

## 许可证

MIT License - 详见 [LICENSE](LICENSE)

## 作者

tie-xue (hotbloodre@gmail.com)
