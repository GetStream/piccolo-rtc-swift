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
            url: "https://github.com/GetStream/piccolo-rtc-swift/releases/download/1.0.1/PiccoloRTCCore.xcframework.zip",
            checksum: "5fe799a0303cf8b72c41ae8c503f53090018de0654c88a5cbff531fb3c0b83b8"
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
