// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "No1Animatable",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "No1AnimatableCore",
            targets: ["No1AnimatableCore"]),
        .library(
            name: "No1AnimatableSlides",
            targets: ["No1AnimatableSlides"]),
    ],
    dependencies: [
        // SlideKitへの依存を追加
        .package(url: "https://github.com/mtj0928/SlideKit", from: "0.4.0")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "No1AnimatableCore",
            dependencies: []),
        .target(
            name: "No1AnimatableSlides",
            dependencies: [
                "No1AnimatableCore",
                .product(name: "SlideKit", package: "SlideKit")
            ]),
        .testTarget(
            name: "No1AnimatableTests",
            dependencies: ["No1AnimatableCore", "No1AnimatableSlides"]),
    ]
)
