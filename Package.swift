// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "DeutschUz",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "DeutschUz",
            targets: ["DeutschUz"]
        )
    ],
    targets: [
        .target(
            name: "DeutschUz",
            path: "Sources/DeutschUz"
        )
    ]
)
