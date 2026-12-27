// swift-tools-version:5.7
import PackageDescription

let languages = ["de", "en", "es", "fr", "it", "ja", "pt", "zh"]

// Binaries: in the tinykw repository, a copy of libs/ios in libs/ (cp -R ../../libs/ios libs).
// In tinykw-swift, the zips attached to its GitHub release (set by ci/build_swift_package.py).
let checksums = [
    "de": "f0ad055c01c8ed96bfec5cc3e3810c4df7efab848ce9b85bf7c54cea6503db85",
    "en": "0aacec26980a176992572fc366f57b028e1f4b977b273246dd9d80c23309cc18",
    "es": "37365a90442859c08d914f059f1e4a3d2304702e9ae6da256ee1523c5061771f",
    "fr": "3c1aeb3872c2fd187e2b4d7078c414631448a6381328af67dddd11b56740ed7f",
    "it": "986a17863ccfe8ea4eb66566b8f6de6b63ee91f858774af45aa0c821ed233369",
    "ja": "b7df54680c4c837145fa3434b78400d5b277d05f045b5e785b12db672cd2414d",
    "pt": "9333eee2516230e2b906b436f688cb0816bbec6b859edcdc9da8884776353224",
    "zh": "8cd377bce4523e770a7fe178b6e8cd200cf1a254f5b6027b813f911cc9e292b5",
]

func binary(_ lang: String) -> Target {
    .binaryTarget(name: "TinyKW_\(lang)", url: "https://github.com/alexpg05/tinykw-swift/releases/download/1.1.12/TinyKW_\(lang).xcframework.zip", checksum: checksums[lang]!)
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
