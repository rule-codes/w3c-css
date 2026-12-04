import Testing
import W3C
import W3C_CSS_Shared

@testable import W3C_CSS_Fonts

enum `RelativeSize Tests` {}

extension `RelativeSize Tests` {
    @Suite
    struct `RelativeSize - Values and Descriptions` {
        @Test(arguments: [
            (W3C.CSS.RelativeSize.smaller, "smaller"),
            (.larger, "larger"),
        ])
        func `relative size has correct description`(size: W3C.CSS.RelativeSize, expected: String) {
            #expect(size.description == expected)
        }

        @Test(arguments: [
            (W3C.CSS.RelativeSize.smaller, "smaller"),
            (.larger, "larger"),
        ])
        func `relative size has correct raw value`(size: W3C.CSS.RelativeSize, expected: String) {
            #expect(size.rawValue == expected)
        }
    }
}

extension `RelativeSize Tests` {
    @Suite
    struct `RelativeSize - CaseIterable Conformance` {
        @Test func `all cases contains both relative sizes`() {
            let allCases = W3C.CSS.RelativeSize.allCases
            #expect(allCases.count == 2)
            #expect(allCases.contains(.smaller))
            #expect(allCases.contains(.larger))
        }

        @Test func `all cases are in correct order`() {
            let allCases = W3C.CSS.RelativeSize.allCases
            #expect(allCases[0] == .smaller)
            #expect(allCases[1] == .larger)
        }
    }
}

extension `RelativeSize Tests` {
    @Suite
    struct `RelativeSize - Hashable Conformance` {
        @Test func `equal relative sizes are equal`() {
            let smaller1 = W3C.CSS.RelativeSize.smaller
            let smaller2 = W3C.CSS.RelativeSize.smaller
            #expect(smaller1 == smaller2)
        }

        @Test func `different relative sizes are not equal`() {
            let smaller = W3C.CSS.RelativeSize.smaller
            let larger = W3C.CSS.RelativeSize.larger
            #expect(smaller != larger)
        }
    }
}

extension `RelativeSize Tests` {
    @Suite
    struct `RelativeSize - RawRepresentable Conformance` {
        @Test(arguments: [
            ("smaller", W3C.CSS.RelativeSize.smaller),
            ("larger", .larger),
        ])
        func `relative size can be created from raw value`(rawValue: String, expected: W3C.CSS.RelativeSize) {
            #expect(W3C.CSS.RelativeSize(rawValue: rawValue) == expected)
        }

        @Test func `invalid raw value returns nil`() {
            #expect(W3C.CSS.RelativeSize(rawValue: "invalid") == nil)
            #expect(W3C.CSS.RelativeSize(rawValue: "small") == nil)
            #expect(W3C.CSS.RelativeSize(rawValue: "large") == nil)
            #expect(W3C.CSS.RelativeSize(rawValue: "medium") == nil)
        }
    }
}

extension `RelativeSize Tests` {
    @Suite
    struct `RelativeSize - CSS Property Usage` {
        @Test func `smaller renders correctly in font-size property`() {
            let fontSize = "font-size: \(W3C.CSS.RelativeSize.smaller)"
            #expect(fontSize == "font-size: smaller")
        }

        @Test func `larger renders correctly in font-size property`() {
            let fontSize = "font-size: \(W3C.CSS.RelativeSize.larger)"
            #expect(fontSize == "font-size: larger")
        }

        @Test(arguments: [
            (W3C.CSS.RelativeSize.smaller, "font-size: smaller"),
            (.larger, "font-size: larger"),
        ])
        func `relative sizes render correctly in context`(size: W3C.CSS.RelativeSize, expected: String) {
            let fontSize = "font-size: \(size)"
            #expect(fontSize == expected)
        }
    }
}

extension `RelativeSize Tests` {
    @Suite
    struct `RelativeSize - CSS Specification` {
        @Test func `smaller makes font one step smaller`() {

            #expect(W3C.CSS.RelativeSize.smaller.description == "smaller")
        }

        @Test func `larger makes font one step larger`() {

            #expect(W3C.CSS.RelativeSize.larger.description == "larger")
        }

        @Test func `relative sizes are context-dependent`() {

            let smaller = W3C.CSS.RelativeSize.smaller
            let larger = W3C.CSS.RelativeSize.larger
            #expect(smaller.description == "smaller")
            #expect(larger.description == "larger")
        }
    }
}

extension `RelativeSize Tests` {
    @Suite
    struct `RelativeSize - Edge Cases` {
        @Test func `no uppercase in raw values`() {
            let allSizes = W3C.CSS.RelativeSize.allCases
            for relativeSize in allSizes {
                #expect(!relativeSize.rawValue.contains(where: { $0.isUppercase }))
            }
        }

        @Test func `case sensitivity in raw value initialization`() {

            #expect(W3C.CSS.RelativeSize(rawValue: "Smaller") == nil)
            #expect(W3C.CSS.RelativeSize(rawValue: "LARGER") == nil)
            #expect(W3C.CSS.RelativeSize(rawValue: "smaller") == .smaller)
        }

        @Test func `relative sizes are single words`() {
            #expect(!W3C.CSS.RelativeSize.smaller.description.contains(" "))
            #expect(!W3C.CSS.RelativeSize.larger.description.contains(" "))
            #expect(!W3C.CSS.RelativeSize.smaller.description.contains("-"))
            #expect(!W3C.CSS.RelativeSize.larger.description.contains("-"))
        }
    }
}

extension `RelativeSize Tests` {
    @Suite
    struct `RelativeSize - Semantic Meaning` {
        @Test func `smaller and larger are semantic opposites`() {

            let smaller = W3C.CSS.RelativeSize.smaller
            let larger = W3C.CSS.RelativeSize.larger

            #expect(smaller != larger)
            #expect(smaller.description != larger.description)
        }

        @Test func `relative sizes modify inherited size`() {

            let smaller = W3C.CSS.RelativeSize.smaller
            let larger = W3C.CSS.RelativeSize.larger

            #expect(!smaller.description.contains("px"))
            #expect(!smaller.description.contains("pt"))
            #expect(!larger.description.contains("px"))
            #expect(!larger.description.contains("pt"))
        }
    }
}

extension `RelativeSize Tests` {
    @Suite
    struct `RelativeSize - Comparison with Absolute Sizes` {
        @Test func `relative sizes are distinct from absolute sizes`() {

            #expect(W3C.CSS.RelativeSize.smaller.description != "small")
            #expect(W3C.CSS.RelativeSize.larger.description != "large")
        }

        @Test func `only two relative size options exist`() {

            #expect(W3C.CSS.RelativeSize.allCases.count == 2)
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `RelativeSize - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `relative size raw value access 100K times`() {
            let sizes = W3C.CSS.RelativeSize.allCases
            (0..<100_000).forEach { i in
                _ = sizes[i % sizes.count].rawValue
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `relative size description generation 100K times`() {
            let size = W3C.CSS.RelativeSize.smaller
            for _ in 0..<100_000 {
                _ = size.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `relative size comparison 100K times`() {
            let smaller = W3C.CSS.RelativeSize.smaller
            let sizes = W3C.CSS.RelativeSize.allCases
            (0..<100_000).forEach { i in
                _ = sizes[i % sizes.count] == smaller
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `relative size case iteration 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.RelativeSize.allCases
            }
        }
    }
}
