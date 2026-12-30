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
      url: "https://github.com/smileidentity/custos-spm/releases/download/v0.0.1-SNAPSHOT.11/CustosFFI.xcframework.zip",
      checksum: "8aeba75524082aae2cd0960d1d810a6fe224dd2cb577b07d2bd7dad361012f27"
    ),
    .binaryTarget(
      name: "Custos",
      url: "https://github.com/smileidentity/custos-spm/releases/download/v0.0.1-SNAPSHOT.11/Custos.xcframework.zip",
      checksum: "d0cbee821276b82cb015241320b966d2acb48382f225021f3f520d11d5bd8197"
    ),
    .binaryTarget(
      name: "CustosTesting",
      url: "https://github.com/smileidentity/custos-spm/releases/download/v0.0.1-SNAPSHOT.11/CustosTesting.xcframework.zip",
      checksum: "770b61cc9a0e57e885b24134223a06d35fc17b547ae52ef140fdcdf33c90952d"
    ),
  ]
)
