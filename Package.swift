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
            url: "https://github.com/GetStream/piccolo-rtc-swift/releases/download/2.1.2/PiccoloRTCCore.xcframework.zip",
            checksum: "90fc28f491773150ae3e50bcd9108e06d28eba7b94954eefe75caf5e580cdd7e"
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
