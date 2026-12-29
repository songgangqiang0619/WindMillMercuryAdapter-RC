// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillMercuryAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "MercuryAdapter", targets: ["MercuryAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.12.3"),
        .package(url: "https://github.com/bayescom/iOS_BayesSDK.git", exact: "5.0.1")
    ],
    targets: [
        .binaryTarget(name: "WindMillMercuryAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/884bc70e4de5d6edea48d979000694bad21df984bc91f3e671d4f31a6e79bfd8/WindMillMercuryAdapter.xcframework.zip", checksum: "884bc70e4de5d6edea48d979000694bad21df984bc91f3e671d4f31a6e79bfd8"),
        .target(name: "MercuryAdapterSupport", dependencies: [
            .target(name: "WindMillMercuryAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "MercurySDK", package: "ios_bayessdk")
        ])
    ]
)
