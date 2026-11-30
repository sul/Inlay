// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "Inlay",
    platforms: [.iOS(.v11)],
    products: [
        .library(name: "Inlay", targets: ["Inlay"])
    ],
    targets: [
        .target(
            name: "Inlay",
            path: "Sources",
            resources: [.copy("PrivacyInfo.xcprivacy")]
        )
    ]
)
