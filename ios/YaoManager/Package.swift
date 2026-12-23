// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "YaoManager",
    platforms: [
        .iOS(.v15),
        .macOS(.v12)
    ],
    products: [
        .library(
            name: "YaoManagerApp",
            targets: ["YaoManagerApp"]
        )
    ],
    targets: [
        .target(
            name: "YaoManagerApp",
            path: "Sources/YaoManagerApp"
        ),
        .testTarget(
            name: "YaoManagerAppTests",
            dependencies: ["YaoManagerApp"],
            path: "Tests/YaoManagerAppTests"
        )
    ]
)
