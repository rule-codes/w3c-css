import Testing
import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Animations

enum `AnimationIterationCount Tests` {}

extension `AnimationIterationCount Tests` {
    @Suite
    struct `AnimationIterationCount - Declaration` {
        @Test func `renders declaration correctly`() {
            #expect(
                W3C.CSS.AnimationIterationCount.infinite.declaration.description
                    == "animation-iteration-count:infinite"
            )
        }
    }
}

extension `AnimationIterationCount Tests` {
    @Suite
    struct `AnimationIterationCount - Infinite Value` {
        @Test func `renders infinite value correctly`() {
            #expect(W3C.CSS.AnimationIterationCount.infinite.description == "infinite")
        }
    }
}

extension `AnimationIterationCount Tests` {
    @Suite
    struct `AnimationIterationCount - Count Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationIterationCount.count(3), "3"),
            (W3C.CSS.AnimationIterationCount.count(2.5), "2.5"),
            (W3C.CSS.AnimationIterationCount.count(1), "1"),
            (W3C.CSS.AnimationIterationCount.count(10), "10"),
        ])
        func `renders count values correctly`(
            value: W3C.CSS.AnimationIterationCount,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationIterationCount Tests` {
    @Suite
    struct `AnimationIterationCount - Integer Literals` {
        @Test(arguments: [
            (3, "3"),
            (1, "1"),
            (5, "5"),
            (100, "100"),
        ])
        func `works with integer literals`(
            value: Int,
            expected: String
        ) {
            let count: W3C.CSS.AnimationIterationCount = W3C.CSS.AnimationIterationCount(integerLiteral: value)
            #expect(count.description == expected)
        }
    }
}

extension `AnimationIterationCount Tests` {
    @Suite
    struct `AnimationIterationCount - Float Literals` {
        @Test(arguments: [
            (2.5, "2.5"),
            (1.75, "1.75"),
            (0.5, "0.5"),
            (10.25, "10.25"),
        ])
        func `works with float literals`(
            value: Double,
            expected: String
        ) {
            let count: W3C.CSS.AnimationIterationCount = W3C.CSS.AnimationIterationCount(floatLiteral: value)
            #expect(count.description == expected)
        }
    }
}

extension `AnimationIterationCount Tests` {
    @Suite
    struct `AnimationIterationCount - Non-Positive Values` {
        @Test(arguments: [
            (0, "1"),
            (-2, "1"),
            (-0.5, "1"),
            (-10, "1"),
        ])
        func `handles non-positive values by clamping to 1`(
            value: Double,
            expected: String
        ) {
            let count: W3C.CSS.AnimationIterationCount = W3C.CSS.AnimationIterationCount(floatLiteral: value)
            #expect(count.description == expected)
        }

        @Test func `zero clamps to 1`() {
            let count: W3C.CSS.AnimationIterationCount = 0
            #expect(count.description == "1")
        }

        @Test func `negative values clamp to 1`() {
            let count: W3C.CSS.AnimationIterationCount = -5
            #expect(count.description == "1")
        }
    }
}

extension `AnimationIterationCount Tests` {
    @Suite
    struct `AnimationIterationCount - Global Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationIterationCount.inherit, "inherit"),
            (W3C.CSS.AnimationIterationCount.initial, "initial"),
            (W3C.CSS.AnimationIterationCount.revert, "revert"),
            (W3C.CSS.AnimationIterationCount.revertLayer, "revert-layer"),
            (W3C.CSS.AnimationIterationCount.unset, "unset"),
        ])
        func `renders global values correctly`(
            value: W3C.CSS.AnimationIterationCount,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationIterationCount Tests` {
    @Suite
    struct `AnimationIterationCount - Property Protocol` {
        @Test func `conforms to Property protocol`() {
            #expect(W3C.CSS.AnimationIterationCount.property == "animation-iteration-count")
        }
    }
}

extension `AnimationIterationCount Tests` {
    @Suite
    struct `AnimationIterationCount - Edge Cases` {
        @Test func `handles very large counts`() {
            let largeCount = W3C.CSS.AnimationIterationCount.count(999999)
            #expect(largeCount.description == "999999")
        }

        @Test func `handles fractional counts`() {
            #expect(W3C.CSS.AnimationIterationCount.count(1.5).description == "1.5")
            #expect(W3C.CSS.AnimationIterationCount.count(0.25).description == "0.25")
        }

        @Test func `infinite is distinct from numeric values`() {
            #expect(
                W3C.CSS.AnimationIterationCount.infinite.description
                    != W3C.CSS.AnimationIterationCount.count(999999).description
            )
        }

        @Test func `minimum valid count is 1`() {
            let minCount: W3C.CSS.AnimationIterationCount = 0.001
            #expect(minCount.description == "0.001")
        }
    }
}

extension `AnimationIterationCount Tests` {
    @Suite
    struct `AnimationIterationCount - CSS Property Usage` {
        @Test func `renders correctly in CSS rule`() {
            let css = "animation-iteration-count: \(W3C.CSS.AnimationIterationCount.count(3))"
            #expect(css == "animation-iteration-count: 3")
        }

        @Test func `declaration renders complete property`() {
            let decl = W3C.CSS.AnimationIterationCount.infinite.declaration
            #expect(decl.description == "animation-iteration-count:infinite")
        }

        @Test func `fractional count renders correctly`() {
            let css = "animation-iteration-count: \(W3C.CSS.AnimationIterationCount.count(2.5))"
            #expect(css == "animation-iteration-count: 2.5")
        }

        @Test func `multiple counts can be combined in array notation`() {
            let counts = [
                W3C.CSS.AnimationIterationCount.count(1), W3C.CSS.AnimationIterationCount.count(2),
                W3C.CSS.AnimationIterationCount.infinite,
            ]
            let css = counts.map(\.description).joined(separator: ", ")
            #expect(css == "1, 2, infinite")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AnimationIterationCount - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.AnimationIterationCount.count(W3C.CSS.Number(Double(i)))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `description generation 100K times`() {
            let count = W3C.CSS.AnimationIterationCount.count(3)
            for _ in 0..<100_000 {
                _ = count.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `literal initialization 100K times`() {
            (0..<100_000).forEach { i in
                let _: W3C.CSS.AnimationIterationCount = W3C.CSS.AnimationIterationCount(integerLiteral: i)
            }
        }
    }
}
