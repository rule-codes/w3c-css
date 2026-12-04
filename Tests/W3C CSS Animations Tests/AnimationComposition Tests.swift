import Testing
import W3C_CSS_Shared

@testable import W3C_CSS_Animations

enum `AnimationComposition Tests` {}

extension `AnimationComposition Tests` {
    @Suite
    struct `AnimationComposition - Declaration` {
        @Test func `renders declaration correctly`() {
            #expect(
                W3C.CSS.AnimationComposition.replace.declaration.description == "animation-composition:replace"
            )
        }
    }
}

extension `AnimationComposition Tests` {
    @Suite
    struct `AnimationComposition - Basic Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationComposition.replace, "replace"),
            (W3C.CSS.AnimationComposition.add, "add"),
            (W3C.CSS.AnimationComposition.accumulate, "accumulate"),
        ])
        func `renders basic values correctly`(
            value: W3C.CSS.AnimationComposition,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationComposition Tests` {
    @Suite
    struct `AnimationComposition - Global Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationComposition.inherit, "inherit"),
            (W3C.CSS.AnimationComposition.initial, "initial"),
            (W3C.CSS.AnimationComposition.revert, "revert"),
            (W3C.CSS.AnimationComposition.revertLayer, "revert-layer"),
            (W3C.CSS.AnimationComposition.unset, "unset"),
        ])
        func `renders global values correctly`(
            value: W3C.CSS.AnimationComposition,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationComposition Tests` {
    @Suite
    struct `AnimationComposition - Property Protocol` {
        @Test func `conforms to Property protocol`() {
            #expect(W3C.CSS.AnimationComposition.property == "animation-composition")
        }
    }
}

extension `AnimationComposition Tests` {
    @Suite
    struct `AnimationComposition - CaseIterable` {
        @Test func `provides all cases`() {
            let allCases = W3C.CSS.AnimationComposition.allCases
            #expect(allCases.contains(W3C.CSS.AnimationComposition.replace))
            #expect(allCases.contains(W3C.CSS.AnimationComposition.add))
            #expect(allCases.contains(W3C.CSS.AnimationComposition.accumulate))
            #expect(allCases.contains(W3C.CSS.AnimationComposition.inherit))
        }

        @Test func `all cases count is correct`() {
            #expect(W3C.CSS.AnimationComposition.allCases.count >= 8)
        }
    }
}

extension `AnimationComposition Tests` {
    @Suite
    struct `AnimationComposition - Edge Cases` {
        @Test func `all composition modes are distinct`() {
            #expect(W3C.CSS.AnimationComposition.replace != W3C.CSS.AnimationComposition.add)
            #expect(W3C.CSS.AnimationComposition.add != W3C.CSS.AnimationComposition.accumulate)
            #expect(W3C.CSS.AnimationComposition.accumulate != W3C.CSS.AnimationComposition.replace)
        }

        @Test func `global values work with composition types`() {
            let inherit = W3C.CSS.AnimationComposition.inherit
            #expect(inherit.description == "inherit")
        }
    }
}

extension `AnimationComposition Tests` {
    @Suite
    struct `AnimationComposition - CSS Property Usage` {
        @Test func `renders correctly in CSS rule`() {
            let css = "animation-composition: \(W3C.CSS.AnimationComposition.replace)"
            #expect(css == "animation-composition: replace")
        }

        @Test func `declaration renders complete property`() {
            let decl = W3C.CSS.AnimationComposition.add.declaration
            #expect(decl.description == "animation-composition:add")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AnimationComposition - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `creation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.AnimationComposition.replace
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `description generation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.AnimationComposition.add.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `case iteration 10K times`() {
            for _ in 0..<10_000 {
                _ = W3C.CSS.AnimationComposition.allCases
            }
        }
    }
}
