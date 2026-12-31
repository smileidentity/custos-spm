# custos, the Swift package

The Swift Package Manager distribution of **custos**, the device integrity engine behind the Smile ID
SDKs.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/spm-install-dark.svg">
  <img alt="Three steps. Add the package github.com/smileidentity/custos-spm in Xcode at an exact version. Tick the Custos product; CustosTesting is for test targets only. Then import Custos, and the build succeeds." src="assets/readme/spm-install-light.svg">
</picture>

## Install

```swift
.package(url: "https://github.com/smileidentity/custos-spm", exact: "0.0.1-SNAPSHOT.12")
```

Pin it exactly. An app that uses a Smile ID SDK takes the version that SDK pins, or leaves
custos-spm out and lets the SDK bring it in.

| Product | For |
|---|---|
| `Custos` | the library. Start here |
| `CustosTesting` | test targets only |

iOS 15 or later · Swift tools 6.0 · built with Xcode 27.1 · no third-party dependencies

## Releases

[Releases](https://github.com/smileidentity/custos-spm/releases) lists every version with its
xcframeworks and their SHA-256 sums. A snapshot, `x.y.z-SNAPSHOT.N`, is for testing only, and the
`snapshot` branch follows the newest.

MIT licensed. See [LICENSE](LICENSE).
