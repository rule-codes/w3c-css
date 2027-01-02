// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "w3c-css",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [

        .library(name: "W3C CSS", targets: ["W3C CSS"]),
        .library(name: "W3C CSS Values", targets: ["W3C CSS Values"]),
        .library(name: "W3C CSS IEC 61966", targets: ["W3C CSS IEC 61966"]),
        .library(name: "W3C CSS Color", targets: ["W3C CSS Color"]),
        .library(name: "W3C CSS Syntax", targets: ["W3C CSS Syntax"]),
        .library(name: "W3C CSS Cascade", targets: ["W3C CSS Cascade"]),
        .library(name: "W3C CSS Selectors", targets: ["W3C CSS Selectors"]),
        .library(name: "W3C CSS Variables", targets: ["W3C CSS Variables"]),

        .library(name: "W3C CSS Display", targets: ["W3C CSS Display"]),
        .library(name: "W3C CSS Flexbox", targets: ["W3C CSS Flexbox"]),
        .library(name: "W3C CSS Grid", targets: ["W3C CSS Grid"]),
        .library(name: "W3C CSS Positioning", targets: ["W3C CSS Positioning"]),
        .library(name: "W3C CSS Multicolumn", targets: ["W3C CSS Multicolumn"]),
        .library(name: "W3C CSS Box Model", targets: ["W3C CSS Box Model"]),

        .library(name: "W3C CSS Text", targets: ["W3C CSS Text"]),
        .library(name: "W3C CSS Fonts", targets: ["W3C CSS Fonts"]),
        .library(name: "W3C CSS Text Decoration", targets: ["W3C CSS Text Decoration"]),
        .library(name: "W3C CSS Writing Modes", targets: ["W3C CSS Writing Modes"]),

        .library(name: "W3C CSS Backgrounds", targets: ["W3C CSS Backgrounds"]),
        .library(name: "W3C CSS Images", targets: ["W3C CSS Images"]),
        .library(name: "W3C CSS Transforms", targets: ["W3C CSS Transforms"]),
        .library(name: "W3C CSS Filters", targets: ["W3C CSS Filters"]),
        .library(name: "W3C CSS Masking", targets: ["W3C CSS Masking"]),
        .library(name: "W3C CSS Compositing", targets: ["W3C CSS Compositing"]),

        .library(name: "W3C CSS Animations", targets: ["W3C CSS Animations"]),
        .library(name: "W3C CSS Transitions", targets: ["W3C CSS Transitions"]),
        .library(name: "W3C CSS Easing", targets: ["W3C CSS Easing"]),

        .library(name: "W3C CSS Media Queries", targets: ["W3C CSS Media Queries"]),

        .library(name: "W3C CSS UI", targets: ["W3C CSS UI"]),
        .library(name: "W3C CSS Pseudo Elements", targets: ["W3C CSS Pseudo Elements"]),
        .library(name: "W3C CSS Pseudo Classes", targets: ["W3C CSS Pseudo Classes"]),

        .library(name: "W3C CSS Containment", targets: ["W3C CSS Containment"]),
        .library(name: "W3C CSS Scroll", targets: ["W3C CSS Scroll"]),
        .library(name: "W3C CSS Logical", targets: ["W3C CSS Logical"]),
        .library(name: "W3C CSS Alignment", targets: ["W3C CSS Alignment"]),

        .library(name: "W3C CSS Lists", targets: ["W3C CSS Lists"]),
        .library(name: "W3C CSS Counter Styles", targets: ["W3C CSS Counter Styles"]),
        .library(name: "W3C CSS Paged", targets: ["W3C CSS Paged"]),

        .library(name: "W3C CSS Visual", targets: ["W3C CSS Visual"]),

        .library(name: "W3C CSS Test Support", targets: ["W3C CSS Test Support"]),
    ],
    traits: [
        .trait(name: "IEC61966", description: "The sRGB values of the named colors, from IEC 61966-2-1")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
        .package(url: "https://github.com/rule-codes/w3c-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-compositing", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-cssom", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/formatter",
            branch: "main",
            traits: ["Number", "Conversions", "Tagged"]
        ),
        .package(url: "https://github.com/rule-codes/iec-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/iec-61966", branch: "main"),
        .package(url: "https://github.com/rule-codes/iec-61966-2-1", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/ascii",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/binary", branch: "main", traits: ["Serializer"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/linear", branch: "main"),
        .package(url: "https://github.com/rule-codes/text", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [

        .target(
            name: "W3C CSS",
            dependencies: [
                .product(name: "W3C", package: "w3c-publications"),
                .product(name: "W3C Compositing", package: "w3c-compositing"),
                .product(name: "W3C CSSOM", package: "w3c-cssom"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Binary", package: "binary"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Formatter", package: "formatter"),
                .product(name: "Linear", package: "linear"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Text", package: "text"),
            ]
        ),

        .target(
            name: "W3C CSS Values",
            dependencies: [
                .product(name: "W3C", package: "w3c-publications"), .product(name: "Formatter", package: "formatter"), .product(name: "ASCII", package: "ascii"),
                .target(name: "W3C CSS"),
                .target(name: "W3C CSS Variables"),
            ]
        ),

        .target(
            name: "W3C CSS IEC 61966",
            dependencies: [
                .product(name: "W3C", package: "w3c-publications", condition: .when(traits: ["IEC61966"])),
                .target(name: "W3C CSS"),
                .target(name: "W3C CSS Values"),
                .product(name: "IEC", package: "iec-publications", condition: .when(traits: ["IEC61966"])),
                .product(name: "IEC 61966", package: "iec-61966", condition: .when(traits: ["IEC61966"])),
                .product(name: "IEC 61966-2-1", package: "iec-61966-2-1", condition: .when(traits: ["IEC61966"])),
            ]
        ),

        .target(
            name: "W3C CSS Color",
            dependencies: [.target(name: "W3C CSS Variables"), .target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Syntax")]
        ),

        .target(
            name: "W3C CSS Syntax",
            dependencies: [.target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Selectors")]
        ),

        .target(
            name: "W3C CSS Cascade",
            dependencies: [.target(name: "W3C CSS"), .target(name: "W3C CSS Syntax"), .target(name: "W3C CSS Selectors")]
        ),

        .target(
            name: "W3C CSS Selectors",
            dependencies: [
                .product(name: "W3C", package: "w3c-publications"), .product(name: "Text", package: "text"), .product(name: "Cardinal", package: "cardinal"),
                .target(name: "W3C CSS"),
            ]
        ),

        .target(
            name: "W3C CSS Variables",
            dependencies: [.target(name: "W3C CSS")]
        ),

        .target(
            name: "W3C CSS Display",
            dependencies: [.product(name: "W3C", package: "w3c-publications"), .target(name: "W3C CSS"), .target(name: "W3C CSS Values")]
        ),

        .target(
            name: "W3C CSS Flexbox",
            dependencies: [.target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Alignment")]
        ),

        .target(
            name: "W3C CSS Grid",
            dependencies: [.product(name: "Cardinal", package: "cardinal"), .target(name: "W3C CSS"), .target(name: "W3C CSS Values")]
        ),

        .target(
            name: "W3C CSS Positioning",
            dependencies: [.product(name: "W3C", package: "w3c-publications"), .target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Syntax")]
        ),

        .target(
            name: "W3C CSS Multicolumn",
            dependencies: [
                .product(name: "Cardinal", package: "cardinal"),
                .target(name: "W3C CSS"),
                .target(name: "W3C CSS Values"),
                .target(name: "W3C CSS Color"),
                .target(name: "W3C CSS Backgrounds"),
            ]
        ),

        .target(
            name: "W3C CSS Box Model",
            dependencies: [.target(name: "W3C CSS"), .target(name: "W3C CSS Values")]
        ),

        .target(
            name: "W3C CSS Text",
            dependencies: [
                .product(name: "W3C", package: "w3c-publications"), .product(name: "Cardinal", package: "cardinal"), .target(name: "W3C CSS"), .target(name: "W3C CSS Values"),
                .target(name: "W3C CSS Color"),
            ]
        ),

        .target(
            name: "W3C CSS Fonts",
            dependencies: [
                .product(name: "W3C", package: "w3c-publications"), .product(name: "Ordinal", package: "ordinal"),
                .target(name: "W3C CSS Variables"),
                .target(name: "W3C CSS"),
                .target(name: "W3C CSS Values"),
                .target(name: "W3C CSS Syntax"),
                .target(name: "W3C CSS Text"),
            ]
        ),

        .target(
            name: "W3C CSS Text Decoration",
            dependencies: [.target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Color")]
        ),

        .target(
            name: "W3C CSS Writing Modes",
            dependencies: [.target(name: "W3C CSS")]
        ),

        .target(
            name: "W3C CSS Backgrounds",
            dependencies: [
                .product(name: "Product Macro", package: "product"),
                .target(name: "W3C CSS Variables"), .target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Color"), .target(name: "W3C CSS Images"),
            ]
        ),

        .target(
            name: "W3C CSS Images",
            dependencies: [
                .target(name: "W3C CSS Variables"), .product(name: "W3C", package: "w3c-publications"), .target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Color"),
            ]
        ),

        .target(
            name: "W3C CSS Transforms",
            dependencies: [.target(name: "W3C CSS"), .target(name: "W3C CSS Values")]
        ),

        .target(
            name: "W3C CSS Filters",
            dependencies: [.target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Color")]
        ),

        .target(
            name: "W3C CSS Masking",
            dependencies: [
                .product(name: "Product Macro", package: "product"),
                .target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Images"), .target(name: "W3C CSS Positioning"),
            ]
        ),

        .target(
            name: "W3C CSS Compositing",
            dependencies: [
                .product(name: "W3C Compositing", package: "w3c-compositing"),
                .target(name: "W3C CSS"),
            ]
        ),

        .target(
            name: "W3C CSS Animations",
            dependencies: [
                .product(name: "Product Macro", package: "product"),
                .target(name: "W3C CSS Values"), .target(name: "W3C CSS Syntax"), .product(name: "W3C CSSOM", package: "w3c-cssom"), .product(name: "Cardinal", package: "cardinal"),
                .target(name: "W3C CSS"),
                .target(name: "W3C CSS Easing"),
                .target(name: "W3C CSS Masking"),
                .target(name: "W3C CSS Positioning"),
            ]
        ),

        .target(
            name: "W3C CSS Transitions",
            dependencies: [
                .product(name: "Product Macro", package: "product"),
                .product(name: "Cardinal", package: "cardinal"),
                .target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Easing"), .target(name: "W3C CSS Color"), .target(name: "W3C CSS Syntax"),
            ]
        ),

        .target(
            name: "W3C CSS Easing",
            dependencies: [.target(name: "W3C CSS Variables"), .target(name: "W3C CSS"), .target(name: "W3C CSS Values")]
        ),

        .target(
            name: "W3C CSS Media Queries",
            dependencies: [.product(name: "W3C", package: "w3c-publications"), .target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Syntax")]
        ),

        .target(
            name: "W3C CSS UI",
            dependencies: [.target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Color"), .target(name: "W3C CSS Backgrounds"), .target(name: "W3C CSS Images")]
        ),

        .target(
            name: "W3C CSS Pseudo Elements",
            dependencies: [.product(name: "W3C", package: "w3c-publications"), .target(name: "W3C CSS"), .target(name: "W3C CSS Selectors")]
        ),

        .target(
            name: "W3C CSS Pseudo Classes",
            dependencies: [.product(name: "W3C", package: "w3c-publications"), .target(name: "W3C CSS"), .target(name: "W3C CSS Selectors")]
        ),

        .target(
            name: "W3C CSS Containment",
            dependencies: [.target(name: "W3C CSS Syntax"), .target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Lists")]
        ),

        .target(
            name: "W3C CSS Scroll",
            dependencies: [.target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Color")]
        ),

        .target(
            name: "W3C CSS Logical",
            dependencies: [.target(name: "W3C CSS"), .target(name: "W3C CSS Values")]
        ),

        .target(
            name: "W3C CSS Alignment",
            dependencies: [.product(name: "W3C", package: "w3c-publications"), .target(name: "W3C CSS"), .target(name: "W3C CSS Values")]
        ),

        .target(
            name: "W3C CSS Lists",
            dependencies: [.target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Counter Styles"), .target(name: "W3C CSS Images")]
        ),

        .target(
            name: "W3C CSS Counter Styles",
            dependencies: [.product(name: "Cardinal", package: "cardinal"), .target(name: "W3C CSS"), .target(name: "W3C CSS Syntax")]
        ),

        .target(
            name: "W3C CSS Paged",
            dependencies: [.product(name: "Cardinal", package: "cardinal"), .target(name: "W3C CSS"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Syntax")]
        ),

        .target(
            name: "W3C CSS Visual",
            dependencies: [
                .target(name: "W3C CSS Values"), .target(name: "W3C CSS"),
                .target(name: "W3C CSS Backgrounds"),
                .target(name: "W3C CSS Images"),
                .target(name: "W3C CSS Transforms"),
                .target(name: "W3C CSS Filters"),
                .target(name: "W3C CSS Masking"),
                .target(name: "W3C CSS Compositing"),
                .target(name: "W3C CSS Positioning"),
            ]
        ),

        .target(
            name: "W3C CSS Test Support",
            dependencies: [
                .target(name: "W3C CSS"),
                .target(name: "W3C CSS Color"),
                .target(name: "W3C CSS Pseudo Classes"),
                .target(name: "W3C CSS Pseudo Elements"),
                .target(name: "W3C CSS Syntax"),
                .target(name: "W3C CSS Values"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "W3C CSS Test Support Tests",
            dependencies: [
                .target(name: "W3C CSS Test Support"),
                .target(name: "W3C CSS"),
                .target(name: "W3C CSS Color"),
                .target(name: "W3C CSS Pseudo Classes"),
                .target(name: "W3C CSS Pseudo Elements"),
                .target(name: "W3C CSS Syntax"),
                .target(name: "W3C CSS Values"),
                .target(name: "W3C CSS Alignment"),
                .target(name: "W3C CSS Box Model"),
                .target(name: "W3C CSS Multicolumn"),
                .target(name: "W3C CSS Positioning"),
                .target(name: "W3C CSS Transforms"),
                .product(name: "W3C", package: "w3c-publications"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Alignment Tests",
            dependencies: [
                .target(name: "W3C CSS Values"), .product(name: "W3C", package: "w3c-publications"),
                .target(name: "W3C CSS Alignment"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Animations Tests",
            dependencies: [
                .target(name: "W3C CSS Syntax"), .target(name: "W3C CSS Easing"),
                .target(name: "W3C CSS Animations"),
                .target(name: "W3C CSS Values"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Backgrounds Tests",
            dependencies: [
                .target(name: "W3C CSS Color"), .target(name: "W3C CSS Images"),
                .target(name: "W3C CSS Variables"), .target(name: "W3C CSS"), .product(name: "W3C", package: "w3c-publications"),
                .target(name: "W3C CSS Backgrounds"),
                .target(name: "W3C CSS Values"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Box Model Tests",
            dependencies: [
                .target(name: "W3C CSS Values"), .product(name: "W3C", package: "w3c-publications"),
                .target(name: "W3C CSS Box Model"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Cascade Tests",
            dependencies: [
                .target(name: "W3C CSS Syntax"), .target(name: "W3C CSS Selectors"),
                .target(name: "W3C CSS Cascade"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS IEC 61966 Tests",
            dependencies: [
                .target(name: "W3C CSS"), .target(name: "W3C CSS Values"),
                .target(name: "W3C CSS IEC 61966"),
                .product(name: "IEC", package: "iec-publications", condition: .when(traits: ["IEC61966"])),
                .product(name: "IEC 61966", package: "iec-61966", condition: .when(traits: ["IEC61966"])),
                .product(name: "IEC 61966-2-1", package: "iec-61966-2-1", condition: .when(traits: ["IEC61966"])),
            ]
        ),
        .testTarget(
            name: "W3C CSS Visual Tests",
            dependencies: [
                .target(name: "W3C CSS"), .target(name: "W3C CSS Positioning"),
                .target(name: "W3C CSS Values"), .target(name: "W3C CSS Visual"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Color Tests",
            dependencies: [
                .target(name: "W3C CSS Syntax"),
                .target(name: "W3C CSS"), .product(name: "W3C", package: "w3c-publications"),
                .target(name: "W3C CSS Color"),
                .target(name: "W3C CSS Values"), .target(name: "W3C CSS Variables"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Compositing Tests",
            dependencies: [
                .target(name: "W3C CSS Compositing"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Containment Tests",
            dependencies: [
                .target(name: "W3C CSS Values"), .target(name: "W3C CSS Syntax"),
                .target(name: "W3C CSS Lists"), .target(name: "W3C CSS Containment"),
                .target(name: "W3C CSS"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Counter Styles Tests",
            dependencies: [
                .target(name: "W3C CSS Syntax"), .product(name: "Cardinal", package: "cardinal"),
                .target(name: "W3C CSS Counter Styles"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Display Tests",
            dependencies: [
                .product(name: "W3C", package: "w3c-publications"),
                .target(name: "W3C CSS Display"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Easing Tests",
            dependencies: [
                .target(name: "W3C CSS"), .product(name: "W3C", package: "w3c-publications"),
                .target(name: "W3C CSS Easing"),
                .target(name: "W3C CSS Values"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Filters Tests",
            dependencies: [
                .target(name: "W3C CSS"), .product(name: "W3C", package: "w3c-publications"),
                .target(name: "W3C CSS Filters"),
                .target(name: "W3C CSS Values"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Flexbox Tests",
            dependencies: [
                .product(name: "W3C", package: "w3c-publications"), .target(name: "W3C CSS Values"),
                .target(name: "W3C CSS Flexbox"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Fonts Tests",
            dependencies: [
                .target(name: "W3C CSS Color"), .target(name: "W3C CSS Text"), .target(name: "W3C CSS Values"), .target(name: "W3C CSS Variables"),
                .target(name: "W3C CSS Syntax"), .product(name: "W3C", package: "w3c-publications"), .product(name: "Ordinal", package: "ordinal"),
                .target(name: "W3C CSS Fonts"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Grid Tests",
            dependencies: [
                .target(name: "W3C CSS Variables"), .target(name: "W3C CSS Values"), .product(name: "Cardinal", package: "cardinal"),
                .target(name: "W3C CSS Grid"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Images Tests",
            dependencies: [
                .target(name: "W3C CSS Variables"), .product(name: "W3C", package: "w3c-publications"),
                .target(name: "W3C CSS Images"),
                .target(name: "W3C CSS Color"),
                .target(name: "W3C CSS Values"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Lists Tests",
            dependencies: [
                .target(name: "W3C CSS Images"), .target(name: "W3C CSS Values"),
                .target(name: "W3C CSS Lists"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Logical Tests",
            dependencies: [
                .target(name: "W3C CSS Values"),
                .target(name: "W3C CSS Logical"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Masking Tests",
            dependencies: [
                .target(name: "W3C CSS Variables"), .target(name: "W3C CSS Images"), .target(name: "W3C CSS"), .product(name: "W3C", package: "w3c-publications"),
                .target(name: "W3C CSS Masking"),
                .target(name: "W3C CSS Values"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Media Queries Tests",
            dependencies: [
                .target(name: "W3C CSS Syntax"),
                .target(name: "W3C CSS"), .product(name: "W3C", package: "w3c-publications"),
                .target(name: "W3C CSS Media Queries"),
                .target(name: "W3C CSS Values"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Multicolumn Tests",
            dependencies: [
                .target(name: "W3C CSS Values"), .target(name: "W3C CSS Color"), .target(name: "W3C CSS Backgrounds"),
                .product(name: "Cardinal", package: "cardinal"),
                .target(name: "W3C CSS Multicolumn"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Paged Tests",
            dependencies: [
                .target(name: "W3C CSS Values"), .target(name: "W3C CSS Syntax"), .product(name: "Cardinal", package: "cardinal"),
                .target(name: "W3C CSS Paged"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Positioning Tests",
            dependencies: [
                .target(name: "W3C CSS Values"), .product(name: "W3C", package: "w3c-publications"), .target(name: "W3C CSS Syntax"),
                .target(name: "W3C CSS Positioning"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Pseudo Classes Tests",
            dependencies: [
                .target(name: "W3C CSS Selectors"),
                .product(name: "W3C", package: "w3c-publications"),
                .target(name: "W3C CSS Pseudo Classes"),
                .target(name: "W3C CSS"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Pseudo Elements Tests",
            dependencies: [
                .target(name: "W3C CSS Selectors"), .product(name: "W3C", package: "w3c-publications"),
                .target(name: "W3C CSS Pseudo Elements"),
                .target(name: "W3C CSS"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Scroll Tests",
            dependencies: [
                .target(name: "W3C CSS Color"), .target(name: "W3C CSS Values"),
                .target(name: "W3C CSS Scroll"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Selectors Tests",
            dependencies: [
                .product(name: "W3C", package: "w3c-publications"), .product(name: "Cardinal", package: "cardinal"),
                .target(name: "W3C CSS Selectors"),
                .target(name: "W3C CSS"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Tests",
            dependencies: [
                .target(name: "W3C CSS"), .product(name: "Byte", package: "byte"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Syntax Tests",
            dependencies: [
                .target(name: "W3C CSS Values"),
                .target(name: "W3C CSS Syntax"),
                .target(name: "W3C CSS Selectors"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Text Tests",
            dependencies: [
                .target(name: "W3C CSS Values"),
                .product(name: "W3C", package: "w3c-publications"),
                .target(name: "W3C CSS Text"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Text Decoration Tests",
            dependencies: [
                .target(name: "W3C CSS Values"),
                .target(name: "W3C CSS Text Decoration"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Transforms Tests",
            dependencies: [
                .target(name: "W3C CSS"), .product(name: "W3C", package: "w3c-publications"),
                .target(name: "W3C CSS Transforms"),
                .target(name: "W3C CSS Values"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Transitions Tests",
            dependencies: [
                .target(name: "W3C CSS Syntax"),
                .target(name: "W3C CSS Transitions"),
                .target(name: "W3C CSS"),
                .target(name: "W3C CSS Values"),
                .target(name: "W3C CSS Easing"),
            ]
        ),
        .testTarget(
            name: "W3C CSS UI Tests",
            dependencies: [
                .target(name: "W3C CSS Values"), .product(name: "W3C", package: "w3c-publications"), .target(name: "W3C CSS Backgrounds"), .target(name: "W3C CSS Color"),
                .target(name: "W3C CSS Images"),
                .target(name: "W3C CSS Syntax"),
                .target(name: "W3C CSS UI"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Values Tests",
            dependencies: [
                .target(name: "W3C CSS Variables"), .product(name: "W3C CSSOM", package: "w3c-cssom"), .product(name: "W3C", package: "w3c-publications"),
                .target(name: "W3C CSS Values"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Variables Tests",
            dependencies: [
                .target(name: "W3C CSS Variables"),
                .target(name: "W3C CSS"),
            ]
        ),
        .testTarget(
            name: "W3C CSS Writing Modes Tests",
            dependencies: [
                .target(name: "W3C CSS Writing Modes"),
                .target(name: "W3C CSS"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
