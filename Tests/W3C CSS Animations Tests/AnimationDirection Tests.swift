import Testing
import W3C_CSS_Shared

@testable import W3C_CSS_Animations

enum `AnimationDirection Tests` {}

extension `AnimationDirection Tests` {
    @Suite
    struct `AnimationDirection - Declaration` {
        @Test func `renders declaration correctly`() {
            #expect(W3C.CSS.AnimationDirection.normal.declaration.description == "animation-direction:normal")
        }
    }
}

extension `AnimationDirection Tests` {
    @Suite
    struct `AnimationDirection - Basic Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationDirection.normal, "normal"),
            (W3C.CSS.AnimationDirection.reverse, "reverse"),
            (W3C.CSS.AnimationDirection.alternate, "alternate"),
            (W3C.CSS.AnimationDirection.alternateReverse, "alternate-reverse"),
        ])
        func `renders basic values correctly`(
            value: W3C.CSS.AnimationDirection,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationDirection Tests` {
    @Suite
    struct `AnimationDirection - Global Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationDirection.inherit, "inherit"),
            (W3C.CSS.AnimationDirection.initial, "initial"),
            (W3C.CSS.AnimationDirection.revert, "revert"),
            (W3C.CSS.AnimationDirection.revertLayer, "revert-layer"),
            (W3C.CSS.AnimationDirection.unset, "unset"),
        ])
        func `renders global values correctly`(
            value: W3C.CSS.AnimationDirection,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationDirection Tests` {
    @Suite
    struct `AnimationDirection - Property Protocol` {
        @Test func `conforms to Property protocol`() {
            #expect(W3C.CSS.AnimationDirection.property == "animation-direction")
        }
    }
}

extension `AnimationDirection Tests` {
    @Suite
    struct `AnimationDirection - CaseIterable` {
        @Test func `provides all cases`() {
            let allCases = W3C.CSS.AnimationDirection.allCases
            #expect(allCases.contains(W3C.CSS.AnimationDirection.normal))
            #expect(allCases.contains(W3C.CSS.AnimationDirection.reverse))
            #expect(allCases.contains(W3C.CSS.AnimationDirection.alternate))
            #expect(allCases.contains(W3C.CSS.AnimationDirection.alternateReverse))
            #expect(allCases.contains(W3C.CSS.AnimationDirection.inherit))
        }

        @Test func `all cases count is correct`() {
            #expect(W3C.CSS.AnimationDirection.allCases.count >= 9)
        }
    }
}

extension `AnimationDirection Tests` {
    @Suite
    struct `AnimationDirection - Edge Cases` {
        @Test func `all direction values are distinct`() {
            #expect(W3C.CSS.AnimationDirection.normal != W3C.CSS.AnimationDirection.reverse)
            #expect(W3C.CSS.AnimationDirection.alternate != W3C.CSS.AnimationDirection.alternateReverse)
            #expect(W3C.CSS.AnimationDirection.normal != W3C.CSS.AnimationDirection.alternate)
        }

        @Test func `alternate-reverse has hyphenated format`() {
            #expect(W3C.CSS.AnimationDirection.alternateReverse.description == "alternate-reverse")
        }
    }
}

extension `AnimationDirection Tests` {
    @Suite
    struct `AnimationDirection - CSS Property Usage` {
        @Test func `renders correctly in CSS rule`() {
            let css = "animation-direction: \(W3C.CSS.AnimationDirection.alternate)"
            #expect(css == "animation-direction: alternate")
        }

        @Test func `declaration renders complete property`() {
            let decl = W3C.CSS.AnimationDirection.reverse.declaration
            #expect(decl.description == "animation-direction:reverse")
        }

        @Test func `multiple directions can be combined in array notation`() {
            let directions = [
                W3C.CSS.AnimationDirection.normal, W3C.CSS.AnimationDirection.reverse, W3C.CSS.AnimationDirection.alternate,
            ]
            let css = directions.map(\.description).joined(separator: ", ")
            #expect(css == "normal, reverse, alternate")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AnimationDirection - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `creation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.AnimationDirection.normal
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `description generation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.AnimationDirection.alternate.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `case iteration 10K times`() {
            for _ in 0..<10_000 {
                _ = W3C.CSS.AnimationDirection.allCases
            }
        }
    }
}
