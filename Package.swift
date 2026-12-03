// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorReader",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorReader",
            targets: ["ReaderPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "ReaderPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/ReaderPlugin"),
        .testTarget(
            name: "ReaderPluginTests",
            dependencies: ["ReaderPlugin"],
            path: "ios/Tests/ReaderPluginTests")
    ]
)
