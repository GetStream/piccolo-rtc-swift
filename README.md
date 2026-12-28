# PiccoloRTC for Swift

Swift Package Manager distribution of [PiccoloRTC](https://github.com/GetStream/PiccoloRTC), the QUIC voice SDK. The Rust and Opus core comes as a prebuilt XCFramework attached to each [release](https://github.com/GetStream/piccolo-rtc-swift/releases), so you don't need a Rust toolchain or the full source repository.

## Install

Requires iOS 15 or later. QUIC runs on iOS 16 and later, and iOS 15 uses TLS/TCP and WebSocket. In Xcode, choose **File > Add Package Dependencies** and enter `https://github.com/GetStream/piccolo-rtc-swift`, or add it to `Package.swift`:

```swift
.package(url: "https://github.com/GetStream/piccolo-rtc-swift.git", from: "1.0.0")
// .product(name: "PiccoloRTC", package: "piccolo-rtc-swift")
```

The XCFramework is `arm64` only. On Apple silicon, pass `ARCHS=arm64 ONLY_ACTIVE_ARCH=YES` if a simulator build asks for `x86_64`.

## Use

```swift
import PiccoloRTC

let call = try PiccoloCall(config: .init(
    auth: .token(jwt),
    url: "sfu.example.com:443",
    callCID: "default:call-1"
))

try await call.join()
```

Add `NSMicrophoneUsageDescription` to your `Info.plist`, and `UIBackgroundModes: audio` for background calls. See the [main repository](https://github.com/GetStream/PiccoloRTC) for documentation and a demo app.

## Contributing

Don't edit `Sources/` here. The release workflow in [GetStream/PiccoloRTC](https://github.com/GetStream/PiccoloRTC) copies it from `ios/` and updates `Package.swift` on every version tag. Send issues and pull requests to that repository.

## License

Apache 2.0. See [LICENSE](LICENSE). The XCFramework includes libopus under its BSD license, in `LICENSE-opus` inside the archive.
