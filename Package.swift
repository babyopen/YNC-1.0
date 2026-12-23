// swift-tools-version: 5.9
import PackageDescription

// 仓库根目录的工作区 Package：让在根目录运行的 `swift build` / `swift test`
// （包括现有的 Swift CI）能构建并测试 ios/YaoManager 里的业务库。
// iOS App 本体请打开 ios/YaoManager.xcodeproj。
let package = Package(
    name: "YaoManagerWorkspace",
    defaultLocalization: "zh-Hans",
    platforms: [
        .iOS(.v15),
        .macOS(.v12)
    ],
    products: [
        .library(
            name: "YaoManagerWorkspace",
            targets: ["YaoManagerWorkspace"]
        )
    ],
    dependencies: [
        .package(path: "ios/YaoManager")
    ],
    targets: [
        .target(
            name: "YaoManagerWorkspace",
            dependencies: [
                .product(name: "YaoManagerApp", package: "YaoManager")
            ]
        ),
        .testTarget(
            name: "YaoManagerWorkspaceTests",
            dependencies: [
                "YaoManagerWorkspace",
                .product(name: "YaoManagerApp", package: "YaoManager")
            ]
        )
    ]
)
