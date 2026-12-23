// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "flutter_sound",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "flutter-sound", targets: ["flutter_sound"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(
            url: "https://github.com/Sotatek-AndryTran/flutter_sound_core.git",
            revision: "2c52230b3da749848f087d1bcf8928abc65f7637"
        ),
    ],
    targets: [
        // ios/Classes/TaudioPlugin.swift is left out on purpose: a SwiftPM target cannot mix
        // Swift and Objective-C, and the registered pluginClass is FlutterSound (Objective-C).
        .target(
            name: "flutter_sound",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "flutter_sound_core", package: "flutter_sound_core"),
            ],
            cSettings: [
                // The sources import their own headers without a directory prefix.
                .headerSearchPath("include/flutter_sound")
            ],
            linkerSettings: [
                .linkedFramework("AVFoundation")
            ]
        )
    ],
    // Same dialect as the CocoaPods build.
    cxxLanguageStandard: .gnucxx14
)
