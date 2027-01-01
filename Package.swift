// swift-tools-version:5.7
import PackageDescription

let languages = ["de", "en", "es", "fr", "it", "ja", "pt", "zh"]

// Binaries: in the tinykw repository, a copy of libs/ios in libs/ (cp -R ../../libs/ios libs).
// In tinykw-swift, the zips attached to its GitHub release (set by ci/build_swift_package.py).
let checksums = [
    "de": "66205c9e4cd48abca08eb44bf81cd35cc4b9e44044fd75fba86905142360597e",
    "en": "c1150cf2b36635426a162d789089192d4fffe382deda7814a94045a8d8947c0c",
    "es": "c766605e722b7c5469951c3e8e2a58fff20af52bc1869ffe4ab6d04d767448ae",
    "fr": "2ebcd2c702b699ea1c52498dcc7c0af3164300ea09129fb9ef42c9dee305995e",
    "it": "6d4564f0bb9be57eba4da02368a020e69b7e2f4745aa9eee4944657b3a7be613",
    "ja": "dbe7578b346c69af7c22bc1ce292d479767449bea845ba5537602a7183aeea17",
    "pt": "38426655522d6e383c53acb10d06bc3d1de5761ecda13f7585b2fcc72d527bfa",
    "zh": "bfbacc7badcb449a83bde6a33dfeb9a8e499ba6d04fc83e3e3b9a7d03bc5f2f5",
]

func binary(_ lang: String) -> Target {
    .binaryTarget(name: "TinyKW_\(lang)", url: "https://github.com/alexpg05/tinykw-swift/releases/download/1.3.0/TinyKW_\(lang).xcframework.zip", checksum: checksums[lang]!)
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
