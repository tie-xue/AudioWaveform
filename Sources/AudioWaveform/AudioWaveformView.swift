//
//  AudioWaveformView.swift
//  AudioWaveform
//
//  An animated audio waveform visualization component for iOS.
//  Uses SnapKit for Auto Layout constraints.
//

import UIKit
import SnapKit

// MARK: - Animation Style

/// Waveform animation style options.
public enum WaveformAnimationStyle: String, CaseIterable {
    /// Completely random bar heights
    case random = "random"

    /// Natural audio waveform simulation with main/supporting bars (recommended)
    case natural = "natural"

    /// Gentle variation, suitable for voice/speech
    case gentle = "gentle"
}

// MARK: - Configuration

/// Configuration for audio waveform appearance and behavior.
public struct AudioWaveformConfig {
    /// Number of bars in the waveform
    public var barCount: Int = 5

    /// Width of each bar
    public var barWidth: CGFloat = 2

    /// Spacing between bars
    public var barSpacing: CGFloat = 2

    /// Color of the bars
    public var barColor: UIColor = .white

    /// Corner radius of each bar
    public var barCornerRadius: CGFloat = 1

    /// Minimum bar height
    public var minHeight: CGFloat = 4

    /// Maximum bar height
    public var maxHeight: CGFloat = 16

    /// Duration of each animation transition
    public var animationDuration: TimeInterval = 0.35

    /// Interval between animation updates (legacy, use updateFrequency instead)
    public var animationInterval: TimeInterval = 0.15

    /// Frequency of height updates (recommended parameter)
    public var updateFrequency: TimeInterval = 0.35

    /// Animation style
    public var animationStyle: WaveformAnimationStyle = .random

    /// Default configuration
    public static var `default`: AudioWaveformConfig {
        return AudioWaveformConfig()
    }

    /// Voice-optimized configuration with smooth natural animation
    public static var voice: AudioWaveformConfig {
        var config = AudioWaveformConfig()
        config.barCount = 5
        config.barWidth = 2
        config.barSpacing = 1
        config.barColor = .white
        config.barCornerRadius = 1
        config.minHeight = 4
        config.maxHeight = 14
        config.animationDuration = 0.1
        config.updateFrequency = 0.1
        config.animationStyle = .natural
        return config
    }

    /// Music-optimized configuration with dynamic animation
    public static var music: AudioWaveformConfig {
        var config = AudioWaveformConfig()
        config.barCount = 7
        config.barWidth = 3
        config.barSpacing = 2
        config.barColor = .systemGreen
        config.barCornerRadius = 1.5
        config.minHeight = 4
        config.maxHeight = 24
        config.animationDuration = 0.15
        config.updateFrequency = 0.15
        config.animationStyle = .natural
        return config
    }

    /// Compact configuration for small spaces
    public static var compact: AudioWaveformConfig {
        var config = AudioWaveformConfig()
        config.barCount = 3
        config.barWidth = 2
        config.barSpacing = 1
        config.barColor = .white
        config.barCornerRadius = 1
        config.minHeight = 3
        config.maxHeight = 10
        config.animationDuration = 0.2
        config.updateFrequency = 0.2
        config.animationStyle = .gentle
        return config
    }

    public init() {}

    public init(
        barCount: Int = 5,
        barWidth: CGFloat = 2,
        barSpacing: CGFloat = 2,
        barColor: UIColor = .white,
        barCornerRadius: CGFloat = 1,
        minHeight: CGFloat = 4,
        maxHeight: CGFloat = 16,
        animationDuration: TimeInterval = 0.35,
        updateFrequency: TimeInterval = 0.35,
        animationStyle: WaveformAnimationStyle = .random
    ) {
        self.barCount = barCount
        self.barWidth = barWidth
        self.barSpacing = barSpacing
        self.barColor = barColor
        self.barCornerRadius = barCornerRadius
        self.minHeight = minHeight
        self.maxHeight = maxHeight
        self.animationDuration = animationDuration
        self.updateFrequency = updateFrequency
        self.animationInterval = updateFrequency
        self.animationStyle = animationStyle
    }
}

// MARK: - AudioWaveformView

/// An animated audio waveform visualization view.
///
/// AudioWaveformView displays a configurable set of animated bars that simulate
/// audio waveform visualization. It supports multiple animation styles and
/// is fully customizable through `AudioWaveformConfig`.
///
/// Example usage:
/// ```swift
/// let waveform = AudioWaveformView(config: .voice)
/// view.addSubview(waveform)
/// waveform.snp.makeConstraints { make in
///     make.center.equalToSuperview()
///     make.size.equalTo(CGSize(width: 30, height: 20))
/// }
/// waveform.startAnimating()
/// ```
public class AudioWaveformView: UIView, WaveformAnimatable {

    // MARK: - Properties

    /// Current configuration
    private var config: AudioWaveformConfig

    /// Bar views array
    private var barViews: [UIView] = []

    /// Animation timer
    private var animationTimer: Timer?

    /// Animation state
    private(set) public var isAnimating = false

    // MARK: - Initialization

    /// Create a waveform view with configuration.
    ///
    /// - Parameter config: Waveform configuration (defaults to `.default`)
    public init(config: AudioWaveformConfig = .default) {
        self.config = config
        super.init(frame: .zero)
        setupUI()
    }

    required init?(coder: NSCoder) {
        self.config = .default
        super.init(coder: coder)
        setupUI()
    }

    // MARK: - Setup

    private func setupUI() {
        backgroundColor = .clear
        createBars()
    }

    private func createBars() {
        // Remove existing bars
        barViews.forEach { $0.removeFromSuperview() }
        barViews.removeAll()

        // Create new bars with SnapKit constraints
        for i in 0..<config.barCount {
            let barView = UIView()
            barView.backgroundColor = config.barColor
            barView.layer.cornerRadius = config.barCornerRadius
            barView.layer.masksToBounds = true
            addSubview(barView)
            barViews.append(barView)

            barView.snp.makeConstraints { make in
                make.width.equalTo(config.barWidth)
                make.centerY.equalToSuperview()
                make.height.equalTo(config.minHeight)

                if i == 0 {
                    // Calculate center offset for the entire bar group
                    let totalBarsWidth = CGFloat(config.barCount) * config.barWidth
                    let totalSpacing = CGFloat(max(0, config.barCount - 1)) * config.barSpacing
                    let totalWidth = totalBarsWidth + totalSpacing
                    let centerOffset = -totalWidth / 2 + config.barWidth / 2
                    make.centerX.equalToSuperview().offset(centerOffset)
                } else {
                    make.leading.equalTo(barViews[i-1].snp.trailing).offset(config.barSpacing)
                }
            }
        }
    }

    // MARK: - Layout

    public override func layoutSubviews() {
        super.layoutSubviews()
        // SnapKit handles layout automatically
    }

    // MARK: - Public Methods

    /// Update the waveform configuration.
    ///
    /// - Parameter config: New configuration to apply
    public func updateConfig(_ config: AudioWaveformConfig) {
        self.config = config
        createBars()

        if isAnimating {
            stopAnimating()
            startAnimating()
        }
    }

    /// Start the waveform animation.
    public func startAnimating() {
        guard !isAnimating else { return }

        isAnimating = true

        // Execute first animation immediately
        animateBars()

        // Set up timer for continuous animation
        let interval = config.updateFrequency > 0 ? config.updateFrequency : config.animationInterval
        animationTimer = Timer.scheduledTimer(
            withTimeInterval: interval,
            repeats: true
        ) { [weak self] _ in
            self?.animateBars()
        }
    }

    /// Stop the waveform animation and reset bars.
    public func stopAnimating() {
        guard isAnimating else { return }

        isAnimating = false

        animationTimer?.invalidate()
        animationTimer = nil

        resetBars()
    }

    // MARK: - Private Methods

    private func animateBars() {
        let heights = generateHeightsForStyle(config.animationStyle)

        for (index, barView) in barViews.enumerated() {
            guard index < heights.count else { continue }

            let newHeight = heights[index]

            barView.snp.updateConstraints { make in
                make.height.equalTo(newHeight)
            }
        }

        UIView.animate(withDuration: config.animationDuration) {
            self.layoutIfNeeded()
        }
    }

    private func generateHeightsForStyle(_ style: WaveformAnimationStyle) -> [CGFloat] {
        let count = barViews.count
        var heights: [CGFloat] = []

        switch style {
        case .random:
            for _ in 0..<count {
                heights.append(CGFloat.random(in: config.minHeight...config.maxHeight))
            }

        case .natural:
            heights = generateNaturalWaveform(count: count)

        case .gentle:
            heights = generateGentleWaveform(count: count)
        }

        return heights
    }

    /// Generate natural waveform heights with main/supporting bar pattern.
    private func generateNaturalWaveform(count: Int) -> [CGFloat] {
        var heights: [CGFloat] = []
        let range = config.maxHeight - config.minHeight

        // Randomly select 1-2 "main" bars for higher values
        var mainBars = Set([Int.random(in: 0..<count)])
        if count >= 3 && Bool.random() {
            var secondMain = Int.random(in: 0..<count)
            while secondMain == mainBars.first! {
                secondMain = Int.random(in: 0..<count)
            }
            mainBars.insert(secondMain)
        }

        for i in 0..<count {
            if mainBars.contains(i) {
                // Main bars: 70%-100% height
                let ratio = CGFloat.random(in: 0.7...1.0)
                heights.append(config.minHeight + range * ratio)
            } else {
                // Supporting bars: 20%-60% height
                let ratio = CGFloat.random(in: 0.2...0.6)
                heights.append(config.minHeight + range * ratio)
            }
        }

        return heights
    }

    /// Generate gentle waveform heights with moderate variation.
    private func generateGentleWaveform(count: Int) -> [CGFloat] {
        var heights: [CGFloat] = []
        let range = config.maxHeight - config.minHeight

        for _ in 0..<count {
            // Gentle mode: mainly 30%-70% range
            let ratio = CGFloat.random(in: 0.3...0.7)
            heights.append(config.minHeight + range * ratio)
        }

        return heights
    }

    private func resetBars() {
        barViews.forEach { barView in
            barView.snp.updateConstraints { make in
                make.height.equalTo(config.minHeight)
            }
        }

        UIView.animate(withDuration: 0.2) {
            self.layoutIfNeeded()
        }
    }

    // MARK: - Deinit

    deinit {
        stopAnimating()
    }
}

// MARK: - Convenience Factory Methods

extension AudioWaveformView {

    /// Create a voice-optimized waveform view.
    ///
    /// - Parameter color: Bar color (default: white)
    /// - Returns: Configured AudioWaveformView
    public static func forVoice(color: UIColor = .white) -> AudioWaveformView {
        var config = AudioWaveformConfig.voice
        config.barColor = color
        return AudioWaveformView(config: config)
    }

    /// Create a music-optimized waveform view.
    ///
    /// - Parameter color: Bar color (default: system green)
    /// - Returns: Configured AudioWaveformView
    public static func forMusic(color: UIColor = .systemGreen) -> AudioWaveformView {
        var config = AudioWaveformConfig.music
        config.barColor = color
        return AudioWaveformView(config: config)
    }

    /// Create a compact waveform view for small spaces.
    ///
    /// - Parameter color: Bar color (default: white)
    /// - Returns: Configured AudioWaveformView
    public static func compact(color: UIColor = .white) -> AudioWaveformView {
        var config = AudioWaveformConfig.compact
        config.barColor = color
        return AudioWaveformView(config: config)
    }
}
