// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Peko-AE-iOS",
    platforms: [.iOS(.v17)],
    products: [
        .library(
            name: "Peko-AE-iOS",
            targets: ["Peko-AE-iOS", "PekoSDK"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/Alamofire/Alamofire.git", .upToNextMajor(from: "5.6.4")),
        .package(url: "https://github.com/alickbass/CodableFirebase", .upToNextMajor(from: "0.2.2")),
        .package(url: "https://github.com/simla-tech/Fastis", .upToNextMajor(from: "3.2.0")),
        .package(url: "https://github.com/WenchaoD/FSCalendar.git", .upToNextMajor(from: "2.8.4")),
        .package(url: "https://github.com/airbnb/lottie-ios", .upToNextMajor(from: "4.5.2")),
        .package(url: "https://github.com/makwanahardik82/NISDK.git", .upToNextMajor(from: "2.0.2")),
        .package(url: "https://github.com/PhoneNumberKit/PhoneNumberKit", .upToNextMajor(from: "5.1.1")),
        .package(url: "https://github.com/PureLayout/PureLayout.git", .upToNextMajor(from: "3.1.9")),
        .package(url: "https://github.com/warchimede/RangeSlider", .upToNextMajor(from: "1.2.0")),
        .package(url: "https://github.com/SDWebImage/SDWebImage.git", .upToNextMajor(from: "5.21.2")),
        .package(url: "https://github.com/Juanpe/SkeletonView.git", .upToNextMajor(from: "1.7.0"))
    ],
    targets: [
        .target(
            name: "Peko-AE-iOS",
            dependencies: [
                .product(name: "Alamofire", package: "Alamofire"),
                .product(name: "CodableFirebase", package: "CodableFirebase"),
                .product(name: "Fastis", package: "Fastis"),
                .product(name: "FSCalendar", package: "FSCalendar"),
                .product(name: "Lottie", package: "lottie-ios"),
                .product(name: "NISdk", package: "NISdk"),
                .product(name: "PhoneNumberKit", package: "PhoneNumberKit"),
                .product(name: "PureLayout", package: "PureLayout"),
                .product(name: "WARangeSlider", package: "RangeSlider"),
                .product(name: "SDWebImage", package: "SDWebImage"),
                .product(name: "SkeletonView", package: "SkeletonView")
            ],
        ),
        .binaryTarget(name: "PekoSDK", path: "./PekoSDK.xcframework")
    ]
)
