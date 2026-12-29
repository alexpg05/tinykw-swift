// swift-tools-version:5.7
import PackageDescription

let languages = ["de", "en", "es", "fr", "it", "ja", "pt", "zh"]

// Binaries: in the tinykw repository, a copy of libs/ios in libs/ (cp -R ../../libs/ios libs).
// In tinykw-swift, the zips attached to its GitHub release (set by ci/build_swift_package.py).
let checksums = [
    "de": "27524af351f8fb683a02c931e3e1d7061e9fc01ac7cca092f6841ec87c5f20ff",
    "en": "a808509ec5318ad588d0e43610b3c708ec4942766908b3888a5928ddb2bf2365",
    "es": "a9dc1d065950ae9021b52ed4a4fc110329d99a6e6a2020a0bd8c6bfb2203342c",
    "fr": "8c2dd814564333a3efd61363f458c85ae726a345422e94ff7afe2046a62a702f",
    "it": "ab5ec65f6a5b155721c701f0d048144558c4f9078a50a1af44080728f9eb872f",
    "ja": "78cbb5d59b8424a9045ec9749553c84ff62b331630d6afdc7e531a1436c91471",
    "pt": "4e6eb066f66196b3fb1db8879e50aebb723b59476475241270e551bac147fff8",
    "zh": "5ddbc1fbe59d9253bd959c941983c64af6ee9dd730e6de2721b31e320a97861b",
]

func binary(_ lang: String) -> Target {
    .binaryTarget(name: "TinyKW_\(lang)", url: "https://github.com/alexpg05/tinykw-swift/releases/download/1.2.0/TinyKW_\(lang).xcframework.zip", checksum: checksums[lang]!)
}

let package = Package(
    name: "TinyKW",
    platforms: [.iOS(.v15)],
    // one product per language, apps pick the ones they need
    products: languages.map { .library(name: "TinyKW-\($0)", targets: ["TinyKW", "TinyKW_\($0)"]) },
    targets: [
        .target(name: "TinyKW"),
        .testTarget(name: "TinyKWTests", dependencies: ["TinyKW"] + languages.map { .target(name: "TinyKW_\($0)") },
                    resources: [.copy("audio_files")]),
    ] + languages.map(binary)
)
