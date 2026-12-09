// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "pinwheel",
    platforms: [.iOS("15.0")],
    products: [
        .library(name: "pinwheel", targets: ["pinwheel"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "pinwheel",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                "PinwheelSDK"
            ]
        ),
        .binaryTarget(name: "PinwheelSDK", path: "Frameworks/PinwheelSDK.xcframework")
    ]
)
