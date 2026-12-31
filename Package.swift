// swift-tools-version: 6.0
// custos for iOS, as a Swift package of binary frameworks. Written for each version by custos's
// release: an edit made here is gone with the next.
import PackageDescription

let package = Package(
  name: "Custos",
  platforms: [
    .iOS(.v15)
  ],
  // A binary target has no dependencies of its own, so each product names every framework it loads.
  products: [
    .library(name: "Custos", targets: ["Custos", "CustosFFI"]),
    // For test targets only.
    .library(name: "CustosTesting", targets: ["CustosTesting", "Custos", "CustosFFI"]),
  ],
  targets: [
    .binaryTarget(
      name: "CustosFFI",
      url: "https://github.com/smileidentity/custos-spm/releases/download/v0.0.1-SNAPSHOT.13/CustosFFI.xcframework.zip",
      checksum: "3e4172f39acf1d3dfb08612c58db9bd6a017169b8f893a11df54a7da78bafd84"
    ),
    .binaryTarget(
      name: "Custos",
      url: "https://github.com/smileidentity/custos-spm/releases/download/v0.0.1-SNAPSHOT.13/Custos.xcframework.zip",
      checksum: "30a2195c41d61d8cb012de45e1b6909f579c7e3506e023d13c561e8a320c02a8"
    ),
    .binaryTarget(
      name: "CustosTesting",
      url: "https://github.com/smileidentity/custos-spm/releases/download/v0.0.1-SNAPSHOT.13/CustosTesting.xcframework.zip",
      checksum: "98c2396da18df5ff83604d088f6cd92dd16e55a1fce2b71968a5399a06a4cbab"
    ),
  ]
)
