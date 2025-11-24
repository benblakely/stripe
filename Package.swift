// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "stripe",
    platforms: [
        .macOS(.v12),
    ],
    products: [
        .library(name: "Stripe", targets: ["Stripe"])
    ],
    dependencies: [
        .package(url: "https://github.com/vapor/vapor.git", from: "4.0.0"),
        .package(url: "https://github.com/benblakely/stripe-kit.git", branch: "dependency-update"),
    ],
    targets: [
        .target(name: "Stripe", dependencies: [
            .product(name: "StripeKit", package: "stripe-kit"),
            .product(name: "Vapor", package: "vapor"),
        ]),
    ]
)
