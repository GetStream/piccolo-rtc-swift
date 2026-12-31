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
            url: "https://github.com/GetStream/piccolo-rtc-swift/releases/download/2.2.2/PiccoloRTCCore.xcframework.zip",
            checksum: "8eecd0407ad59728813a494c31e4856fc125d32b26a79840b7dd1c6e687a3387"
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
