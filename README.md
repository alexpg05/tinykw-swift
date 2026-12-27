# iOS binding for TinyKW

For iOS apps written in Swift (iOS 15+).

## Installation

In Xcode: File > Add Package Dependencies, enter `https://github.com/alexpg05/tinykw-swift`, then select the languages to include in the app (TinyKW-en, TinyKW-fr, ...). Several languages can be used in the same app.

Or in a `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/alexpg05/tinykw-swift", from: "1.1.12"),
],
targets: [
    .target(name: "MyApp", dependencies: [.product(name: "TinyKW-en", package: "tinykw-swift")]),
]
```

## Usage

```swift
import TinyKW

let engine = try TkwEngine(language: "en")

// keyword encodings (48 bytes each) can be obtained from https://tinykw.com/encoder
try engine.addKeyword("hello world", helloWorldBytes, 0.5)
try engine.addKeyword("banana split", bananaSplitBytes, 0.5)
engine.setCallback { name in print("\(name) detected") }
// ...
try engine.processFrame(samples) // [Int16] of 480 samples at 16 kHz, calls the callback when a keyword is detected
```

To use the microphone, add `NSMicrophoneUsageDescription` to the app's Info.plist.

## License

TinyKW is licensed under the Apache License 2.0.
Please see [LICENSE](https://github.com/alexpg05/tinykw/tree/main/LICENSE) for details.
