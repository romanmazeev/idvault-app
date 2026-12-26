// swift-tools-version: 6.3
import PackageDescription

let package = Package(
    name: "IDVaultWebsite",
    platforms: [.macOS(.v26)],
    products: [.executable(name: "website", targets: ["Website"])],
    targets: [.executableTarget(name: "Website")]
)
