// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "pawse",
    platforms: [
        .macOS(.v14)
    ],
    targets: [
        .executableTarget(
            name: "pawse",
            path: "Sources"
        )
    ],
)
