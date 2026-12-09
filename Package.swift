// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillMercuryAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "MercuryAdapter", targets: ["MercuryAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.12.2"),
        .package(url: "https://github.com/bayescom/iOS_BayesSDK.git", exact: "5.0.1")
    ],
    targets: [
        .binaryTarget(name: "WindMillMercuryAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/596ee04519c33e561fc7cb4fed47e32619ff5b2dbd5402ce6b7296bf1ccebb11/WindMillMercuryAdapter.xcframework.zip", checksum: "596ee04519c33e561fc7cb4fed47e32619ff5b2dbd5402ce6b7296bf1ccebb11"),
        .target(name: "MercuryAdapterSupport", dependencies: [
            .target(name: "WindMillMercuryAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "MercurySDK", package: "ios_bayessdk")
        ])
    ]
)
