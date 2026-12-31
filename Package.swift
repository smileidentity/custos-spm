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
      url: "https://github.com/smileidentity/custos-spm/releases/download/v0.0.1-SNAPSHOT.12/CustosFFI.xcframework.zip",
      checksum: "06cea5193b3b0a9b1b8e83286f3907087eaa583682b938810ceb597eb6fcab0d"
    ),
    .binaryTarget(
      name: "Custos",
      url: "https://github.com/smileidentity/custos-spm/releases/download/v0.0.1-SNAPSHOT.12/Custos.xcframework.zip",
      checksum: "68ecf4dfca030f06318ef19a4e7c63df077a3d7972e87bb19e4b196282427fbd"
    ),
    .binaryTarget(
      name: "CustosTesting",
      url: "https://github.com/smileidentity/custos-spm/releases/download/v0.0.1-SNAPSHOT.12/CustosTesting.xcframework.zip",
      checksum: "559e1764f64907947feed959786e9550de255390f470bad71972aa0e976cb12c"
    ),
  ]
)
