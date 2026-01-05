// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "AudioWaveform",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "AudioWaveform",
            targets: ["AudioWaveform"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/SnapKit/SnapKit.git", from: "5.6.0")
    ],
    targets: [
        .target(
            name: "AudioWaveform",
            dependencies: ["SnapKit"]
        ),
        .testTarget(
            name: "AudioWaveformTests",
            dependencies: ["AudioWaveform"]
        ),
    ]
)
