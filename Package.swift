// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillBaiduAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "BaiduAdapter", targets: ["BaiduAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC.git", exact: "5.12.4"),
        .package(url: "https://github.com/songgangqiang0619/BaiduMobAdSDK.git", exact: "10.70.0")
    ],
    targets: [
        .binaryTarget(name: "WindMillBaiduAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/4ac23c67e55098d32036dcba55bc2846ce9fbdcc389cba6b083672dd32dee827/WindMillBaiduAdapter.xcframework.zip", checksum: "4ac23c67e55098d32036dcba55bc2846ce9fbdcc389cba6b083672dd32dee827"),
        .target(name: "BaiduAdapterSupport", dependencies: [
            .target(name: "WindMillBaiduAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc"),
            .product(name: "BaiduMobAdSDK", package: "baidumobadsdk")
        ])
    ]
)
