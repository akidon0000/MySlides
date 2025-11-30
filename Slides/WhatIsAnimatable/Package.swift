// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "WhatIsAnimatable",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "WhatIsAnimatableCore",
            targets: ["WhatIsAnimatableCore"]),
        .library(
            name: "WhatIsAnimatableSlides",
            targets: ["WhatIsAnimatableSlides"]),
    ],
    dependencies: [
        // SlideKitへの依存を追加
        .package(url: "https://github.com/mtj0928/SlideKit", from: "0.4.0")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "WhatIsAnimatableCore",
            dependencies: []),
        .target(
            name: "WhatIsAnimatableSlides",
            dependencies: [
                "WhatIsAnimatableCore",
                .product(name: "SlideKit", package: "SlideKit")
            ]),
        .testTarget(
            name: "WhatIsAnimatableTests",
            dependencies: ["WhatIsAnimatableCore", "WhatIsAnimatableSlides"]),
    ]
)
