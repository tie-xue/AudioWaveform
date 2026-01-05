# AudioWaveform

[English](README.md) | [中文](README_CN.md)

An animated audio waveform visualization component for iOS with multiple animation styles and highly configurable appearance.

## Features

- **Multiple Animation Styles**: Random, natural (recommended), and gentle modes
- **Highly Configurable**: Bar count, size, color, spacing, corner radius
- **Preset Configurations**: Voice, music, and compact presets
- **Smooth Animations**: Constraint-based animations using SnapKit
- **Simple API**: Start/stop with `WaveformAnimatable` protocol
- **Factory Methods**: Quick creation with common configurations

## Requirements

- iOS 13.0+
- Swift 5.0+
- SnapKit 5.6+

## Installation

### Swift Package Manager

Add the following to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/tie-xue/AudioWaveform.git", from: "1.0.0")
]
```

Or in Xcode: File → Add Package Dependencies → Enter the repository URL.

### CocoaPods

Add to your `Podfile`:

```ruby
pod 'AudioWaveform', '~> 1.0'
```

Then run:

```bash
pod install
```

## Usage

### Basic Usage

```swift
import AudioWaveform

// Create with default configuration
let waveform = AudioWaveformView()
view.addSubview(waveform)

// Set constraints
waveform.snp.makeConstraints { make in
    make.center.equalToSuperview()
    make.size.equalTo(CGSize(width: 40, height: 20))
}

// Start animation
waveform.startAnimating()

// Stop animation
waveform.stopAnimating()
```

### Using Presets

```swift
// Voice-optimized (smooth, natural animation)
let voiceWaveform = AudioWaveformView(config: .voice)

// Music-optimized (dynamic, more bars)
let musicWaveform = AudioWaveformView(config: .music)

// Compact (for small spaces)
let compactWaveform = AudioWaveformView(config: .compact)
```

### Factory Methods

```swift
// Quick creation with factory methods
let voiceWave = AudioWaveformView.forVoice(color: .white)
let musicWave = AudioWaveformView.forMusic(color: .systemGreen)
let smallWave = AudioWaveformView.compact(color: .gray)
```

### Custom Configuration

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

### Animation Styles

```swift
// Random: Completely random bar heights
config.animationStyle = .random

// Natural: Simulates real audio with main/supporting bars (recommended)
config.animationStyle = .natural

// Gentle: Moderate variation, suitable for voice/speech
config.animationStyle = .gentle
```

### Runtime Configuration Update

```swift
// Update configuration while running
var newConfig = AudioWaveformConfig.music
newConfig.barColor = .systemPink
waveform.updateConfig(newConfig)
```

## Configuration Options

| Property | Type | Default | Description |
|----------|------|---------|-------------|
| `barCount` | `Int` | 5 | Number of bars |
| `barWidth` | `CGFloat` | 2 | Width of each bar |
| `barSpacing` | `CGFloat` | 2 | Spacing between bars |
| `barColor` | `UIColor` | .white | Bar color |
| `barCornerRadius` | `CGFloat` | 1 | Corner radius of bars |
| `minHeight` | `CGFloat` | 4 | Minimum bar height |
| `maxHeight` | `CGFloat` | 16 | Maximum bar height |
| `animationDuration` | `TimeInterval` | 0.35 | Animation transition duration |
| `updateFrequency` | `TimeInterval` | 0.35 | Height update frequency |
| `animationStyle` | `WaveformAnimationStyle` | .random | Animation style |

## Preset Configurations

| Preset | Bars | Style | Best For |
|--------|------|-------|----------|
| `.default` | 5 | random | General use |
| `.voice` | 5 | natural | Voice chat, speech |
| `.music` | 7 | natural | Music players, audio apps |
| `.compact` | 3 | gentle | Small buttons, indicators |

## WaveformAnimatable Protocol

AudioWaveformView conforms to `WaveformAnimatable` protocol:

```swift
public protocol WaveformAnimatable: AnyObject {
    func startAnimating()
    func stopAnimating()
}
```

This allows you to create custom waveform implementations or use polymorphism.

## Example Use Cases

### Audio Player Button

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

### Voice Recording Indicator

```swift
let recordingIndicator = AudioWaveformView.forVoice(color: .systemRed)
// Start when recording begins
recordingIndicator.startAnimating()
```

### Chat Voice Message

```swift
let voiceMessageWaveform = AudioWaveformView(config: .compact)
voiceMessageWaveform.updateConfig(AudioWaveformConfig(
    barCount: 4,
    barColor: .white,
    maxHeight: 12,
    animationStyle: .gentle
))
```

## License

MIT License - see [LICENSE](LICENSE) for details.

## Author

tie-xue (hotbloodre@gmail.com)
