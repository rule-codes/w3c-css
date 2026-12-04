import Testing
import W3C
import W3C_CSS_Shared

@testable import W3C_CSS_Fonts

enum `AbsoluteSize Tests` {}

extension `AbsoluteSize Tests` {
    @Suite
    struct `AbsoluteSize - Values and Descriptions` {
        @Test(arguments: [
            (W3C.CSS.AbsoluteSize.xxSmall, "xx-small"),
            (.xSmall, "x-small"),
            (.small, "small"),
            (.medium, "medium"),
            (.large, "large"),
            (.xLarge, "x-large"),
            (.xxLarge, "xx-large"),
            (.xxxLarge, "xxx-large"),
        ])
        func `absolute size has correct description`(size: W3C.CSS.AbsoluteSize, expected: String) {
            #expect(size.description == expected)
        }

        @Test(arguments: [
            (W3C.CSS.AbsoluteSize.xxSmall, "xx-small"),
            (.xSmall, "x-small"),
            (.small, "small"),
            (.medium, "medium"),
            (.large, "large"),
            (.xLarge, "x-large"),
            (.xxLarge, "xx-large"),
            (.xxxLarge, "xxx-large"),
        ])
        func `absolute size has correct raw value`(size: W3C.CSS.AbsoluteSize, expected: String) {
            #expect(size.rawValue == expected)
        }
    }
}

extension `AbsoluteSize Tests` {
    @Suite
    struct `AbsoluteSize - RawRepresentable Conformance` {
        @Test(arguments: [
            ("xx-small", W3C.CSS.AbsoluteSize.xxSmall),
            ("x-small", .xSmall),
            ("small", .small),
            ("medium", .medium),
            ("large", .large),
            ("x-large", .xLarge),
            ("xx-large", .xxLarge),
            ("xxx-large", .xxxLarge),
        ])
        func `absolute size can be created from raw value`(rawValue: String, expected: W3C.CSS.AbsoluteSize) {
            #expect(W3C.CSS.AbsoluteSize(rawValue: rawValue) == expected)
        }

        @Test func `invalid raw value returns nil`() {
            #expect(W3C.CSS.AbsoluteSize(rawValue: "invalid") == nil)
            #expect(W3C.CSS.AbsoluteSize(rawValue: "xxxx-large") == nil)
            #expect(W3C.CSS.AbsoluteSize(rawValue: "tiny") == nil)
        }
    }
}

extension `AbsoluteSize Tests` {
    @Suite
    struct `AbsoluteSize - Hashable Conformance` {
        @Test func `equal absolute sizes are equal`() {
            let small1 = W3C.CSS.AbsoluteSize.small
            let small2 = W3C.CSS.AbsoluteSize.small
            #expect(small1 == small2)
        }

        @Test func `different absolute sizes are not equal`() {
            let small = W3C.CSS.AbsoluteSize.small
            let medium = W3C.CSS.AbsoluteSize.medium
            #expect(small != medium)
        }
    }
}

extension `AbsoluteSize Tests` {
    @Suite
    struct `AbsoluteSize - Logical Ordering` {
        @Test func `sizes follow logical progression from smallest to largest`() {
            let sizes = [
                W3C.CSS.AbsoluteSize.xxSmall,
                .xSmall,
                .small,
                .medium,
                .large,
                .xLarge,
                .xxLarge,
                .xxxLarge,
            ]

            #expect(sizes[0] == .xxSmall)
            #expect(sizes[1] == .xSmall)
            #expect(sizes[2] == .small)
            #expect(sizes[3] == .medium)
            #expect(sizes[4] == .large)
            #expect(sizes[5] == .xLarge)
            #expect(sizes[6] == .xxLarge)
            #expect(sizes[7] == .xxxLarge)
        }

        @Test func `all sizes are unique`() {
            let sizes: [W3C.CSS.AbsoluteSize] = [
                .xxSmall, .xSmall, .small, .medium,
                .large, .xLarge, .xxLarge, .xxxLarge,
            ]
            for i in sizes.indices {
                for j in sizes.indices where i != j {
                    #expect(sizes[i] != sizes[j])
                }
            }
        }
    }
}

extension `AbsoluteSize Tests` {
    @Suite
    struct `AbsoluteSize - CSS Property Usage` {
        @Test func `absolute size renders correctly in font-size property`() {
            let fontSize = "font-size: \(W3C.CSS.AbsoluteSize.medium)"
            #expect(fontSize == "font-size: medium")
        }

        @Test(arguments: [
            (W3C.CSS.AbsoluteSize.small, "font-size: small"),
            (.large, "font-size: large"),
            (.xLarge, "font-size: x-large"),
        ])
        func `various absolute sizes render correctly`(size: W3C.CSS.AbsoluteSize, expected: String) {
            let fontSize = "font-size: \(size)"
            #expect(fontSize == expected)
        }
    }
}

extension `AbsoluteSize Tests` {
    @Suite
    struct `AbsoluteSize - CSS Specification` {
        @Test func `medium is the default baseline size`() {

            #expect(W3C.CSS.AbsoluteSize.medium.description == "medium")
        }

        @Test func `size values use hyphenated format`() {

            #expect(W3C.CSS.AbsoluteSize.xxSmall.description.contains("-"))
            #expect(W3C.CSS.AbsoluteSize.xSmall.description.contains("-"))
            #expect(W3C.CSS.AbsoluteSize.xLarge.description.contains("-"))
            #expect(W3C.CSS.AbsoluteSize.xxLarge.description.contains("-"))
            #expect(W3C.CSS.AbsoluteSize.xxxLarge.description.contains("-"))
        }

        @Test func `single word sizes have no hyphens`() {

            #expect(!W3C.CSS.AbsoluteSize.small.description.contains("-"))
            #expect(!W3C.CSS.AbsoluteSize.medium.description.contains("-"))
            #expect(!W3C.CSS.AbsoluteSize.large.description.contains("-"))
        }
    }
}

extension `AbsoluteSize Tests` {
    @Suite
    struct `AbsoluteSize - Edge Cases` {
        @Test func `smallest size is xx-small`() {
            #expect(W3C.CSS.AbsoluteSize.xxSmall.description == "xx-small")
        }

        @Test func `largest size is xxx-large`() {
            #expect(W3C.CSS.AbsoluteSize.xxxLarge.description == "xxx-large")
        }

        @Test func `no uppercase in raw values`() {
            let allSizes: [W3C.CSS.AbsoluteSize] = [
                .xxSmall, .xSmall, .small, .medium,
                .large, .xLarge, .xxLarge, .xxxLarge,
            ]
            for absoluteSize in allSizes {
                #expect(!absoluteSize.rawValue.contains(where: { $0.isUppercase }))
            }
        }

        @Test func `case sensitivity in raw value initialization`() {

            #expect(W3C.CSS.AbsoluteSize(rawValue: "Medium") == nil)
            #expect(W3C.CSS.AbsoluteSize(rawValue: "SMALL") == nil)
            #expect(W3C.CSS.AbsoluteSize(rawValue: "medium") == .medium)
        }
    }
}

extension `AbsoluteSize Tests` {
    @Suite
    struct `AbsoluteSize - Size Scale` {
        @Test func `progression uses x prefix for extra sizes`() {

            #expect(W3C.CSS.AbsoluteSize.xSmall.description == "x-small")
            #expect(W3C.CSS.AbsoluteSize.xxSmall.description == "xx-small")

            #expect(W3C.CSS.AbsoluteSize.xLarge.description == "x-large")
            #expect(W3C.CSS.AbsoluteSize.xxLarge.description == "xx-large")
            #expect(W3C.CSS.AbsoluteSize.xxxLarge.description == "xxx-large")
        }

        @Test func `base sizes are single words`() {
            #expect(W3C.CSS.AbsoluteSize.small.description == "small")
            #expect(W3C.CSS.AbsoluteSize.medium.description == "medium")
            #expect(W3C.CSS.AbsoluteSize.large.description == "large")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AbsoluteSize - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `absolute size raw value access 100K times`() {
            let sizes: [W3C.CSS.AbsoluteSize] = [
                .xxSmall, .small, .medium, .large, .xxLarge,
            ]
            (0..<100_000).forEach { i in
                _ = sizes[i % sizes.count].rawValue
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `absolute size description generation 100K times`() {
            let size = W3C.CSS.AbsoluteSize.medium
            for _ in 0..<100_000 {
                _ = size.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `absolute size comparison 100K times`() {
            let medium = W3C.CSS.AbsoluteSize.medium
            let sizes: [W3C.CSS.AbsoluteSize] = [
                .xxSmall, .small, .medium, .large, .xxLarge,
            ]
            (0..<100_000).forEach { i in
                _ = sizes[i % sizes.count] == medium
            }
        }
    }
}
