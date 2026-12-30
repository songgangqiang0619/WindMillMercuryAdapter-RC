// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillMercuryAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "MercuryAdapter", targets: ["MercuryAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC.git", exact: "5.12.4"),
        .package(url: "https://github.com/bayescom/iOS_BayesSDK.git", exact: "5.0.2")
    ],
    targets: [
        .binaryTarget(name: "WindMillMercuryAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/c973cf7917427cbe5590fb0088d64f928db3a7bd060e5757ea743a8856de1266/WindMillMercuryAdapter.xcframework.zip", checksum: "c973cf7917427cbe5590fb0088d64f928db3a7bd060e5757ea743a8856de1266"),
        .target(name: "MercuryAdapterSupport", dependencies: [
            .target(name: "WindMillMercuryAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc"),
            .product(name: "MercurySDK", package: "ios_bayessdk")
        ])
    ]
)
