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
            url: "https://github.com/GetStream/piccolo-rtc-swift/releases/download/2.1.4/PiccoloRTCCore.xcframework.zip",
            checksum: "cc5185ba998fada83799040aa6ace5083aa9a6dbb759d803e4e39f144bb27a8a"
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
