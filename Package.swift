// swift-tools-version: 6.3
import PackageDescription

let package = Package(
    name: "IDVaultWebsite",
    platforms: [.macOS(.v26)],
    products: [.executable(name: "website", targets: ["Website"])],
    dependencies: [
        .package(url: "https://github.com/elementary-swift/elementary.git", exact: "0.8.4")
    ],
    targets: [
        .executableTarget(
            name: "Website",
            dependencies: [.product(name: "Elementary", package: "elementary")]
        )
    ]
)
