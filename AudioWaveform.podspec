Pod::Spec.new do |s|
  s.name             = 'AudioWaveform'
  s.version          = '1.0.0'
  s.summary          = 'An animated audio waveform visualization component for iOS'
  s.description      = <<-DESC
    AudioWaveform is an animated audio waveform visualization component for iOS.
    Features:
    - Multiple animation styles (random, natural, gentle)
    - Highly configurable (bar count, size, color, spacing)
    - Preset configurations for voice, music, and compact layouts
    - Smooth constraint-based animations using SnapKit
    - Simple start/stop API with WaveformAnimatable protocol
  DESC
  s.homepage         = 'https://github.com/tie-xue/AudioWaveform'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'tie-xue' => 'hotbloodre@gmail.com' }
  s.source           = { :git => 'https://github.com/tie-xue/AudioWaveform.git', :tag => s.version.to_s }
  s.ios.deployment_target = '13.0'
  s.swift_version    = '5.0'
  s.source_files     = 'Sources/AudioWaveform/**/*'
  s.frameworks       = 'UIKit'
  s.dependency 'SnapKit', '~> 5.6'
end
