// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "GlassAlarm",
    platforms: [
        .macOS("26.0")
    ],
    products: [
        .executable(name: "GlassAlarm", targets: ["GlassAlarm"])
    ],
    targets: [
        .executableTarget(
            name: "GlassAlarm",
            path: "Sources/GlassAlarm"
        )
    ],
    swiftLanguageModes: [.v5]
)
