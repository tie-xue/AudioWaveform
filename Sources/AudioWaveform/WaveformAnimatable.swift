//
//  WaveformAnimatable.swift
//  AudioWaveform
//
//  A protocol for unified waveform animation interface.
//

import Foundation

/// Protocol for unified waveform animation control.
///
/// Implement this protocol to create custom waveform views that can be
/// controlled through a common interface.
public protocol WaveformAnimatable: AnyObject {
    /// Start the waveform animation.
    func startAnimating()

    /// Stop the waveform animation and reset to initial state.
    func stopAnimating()
}
