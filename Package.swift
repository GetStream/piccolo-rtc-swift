// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "PiccoloRTC",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "PiccoloRTC", targets: ["PiccoloRTC"]),
    ],
    targets: [
        // The release workflow in GetStream/PiccoloRTC rewrites the version and checksum.
        .binaryTarget(
            name: "PiccoloRTCCore",
            url: "https://github.com/GetStream/piccolo-rtc-swift/releases/download/2.1.5/PiccoloRTCCore.xcframework.zip",
            checksum: "121166834abb33fdc532af1e112223e659854809cd4047a3a31f5823a1df7d74"
        ),
        .target(
            name: "PiccoloTransportBridge",
            linkerSettings: [
                .linkedFramework("Network"),
                .linkedFramework("Security"),
            ]
        ),
        .target(
            name: "PiccoloRTC",
            dependencies: ["PiccoloRTCCore", "PiccoloTransportBridge"],
            linkerSettings: [
                .linkedFramework("Network"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("Security"),
            ]
        ),
    ]
)
