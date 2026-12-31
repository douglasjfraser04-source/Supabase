// swift-tools-version: 5.9
// SwiftPM harness for the platform-neutral core (used by `swift test` in CI).
// The full iOS app is generated with XcodeGen (see project.yml) and built in Xcode.
import PackageDescription

let package = Package(
    name: "SocialConnectCore",
    platforms: [
        .iOS(.v17),
        .macOS(.v13),
    ],
    products: [
        .library(name: "SocialConnectCore", targets: ["SocialConnectCore"])
    ],
    dependencies: [
        .package(url: "https://github.com/supabase/supabase-swift", from: "2.0.0"),
    ],
    targets: [
        .target(
            name: "SocialConnectCore",
            dependencies: [
                .product(name: "Supabase", package: "supabase-swift")
            ],
            path: "SocialConnect/Core"
        ),
        .testTarget(
            name: "SocialConnectCoreTests",
            dependencies: ["SocialConnectCore"],
            path: "SocialConnectTests"
        ),
    ]
)
