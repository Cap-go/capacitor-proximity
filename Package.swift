// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorProximity",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorProximity",
            targets: ["CapacitorProximityPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorProximityPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapacitorProximityPlugin"),
        .testTarget(
            name: "CapacitorProximityPluginTests",
            dependencies: ["CapacitorProximityPlugin"],
            path: "ios/Tests/CapacitorProximityPluginTests")
    ]
)
