// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "flutter_braintree_payment",
    platforms: [
        .iOS("14.0")
    ],
    products: [
        .library(name: "flutter-braintree-payment", targets: ["flutter_braintree_payment"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        // Same version as in flutter_braintree_payment.podspec: change both.
        .package(url: "https://github.com/braintree/braintree_ios", exact: "6.30.0"),
    ],
    targets: [
        .target(
            name: "flutter_braintree_payment",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "BraintreeCore", package: "braintree_ios"),
                .product(name: "BraintreePayPal", package: "braintree_ios"),
                .product(name: "BraintreeVenmo", package: "braintree_ios"),
            ]
        )
    ]
)
