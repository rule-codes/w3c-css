import Testing
import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Animations

enum `AnimationDuration Tests` {}

extension `AnimationDuration Tests` {
    @Suite
    struct `AnimationDuration - Declaration` {
        @Test func `renders declaration correctly`() {
            #expect(W3C.CSS.AnimationDuration.auto.declaration.description == "animation-duration:auto")
        }
    }
}

extension `AnimationDuration Tests` {
    @Suite
    struct `AnimationDuration - Auto Value` {
        @Test func `renders auto value correctly`() {
            #expect(W3C.CSS.AnimationDuration.auto.description == "auto")
        }
    }
}

extension `AnimationDuration Tests` {
    @Suite
    struct `AnimationDuration - Time Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationDuration.s(3), "3s"),
            (W3C.CSS.AnimationDuration.ms(750), "750ms"),
            (W3C.CSS.AnimationDuration.zero, "0s"),
            (W3C.CSS.AnimationDuration.s(0.5), "0.5s"),
        ])
        func `renders time values correctly`(
            value: W3C.CSS.AnimationDuration,
            expected: String
        ) {
            #expect(value.description == expected)
        }

        @Test func `zero constant has correct value`() {
            #expect(W3C.CSS.AnimationDuration.zero.description == "0s")
        }
    }
}

extension `AnimationDuration Tests` {
    @Suite
    struct `AnimationDuration - Non-Negative Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationDuration.s(-1), "0s"),
            (W3C.CSS.AnimationDuration.ms(-500), "0ms"),
            (W3C.CSS.AnimationDuration.s(-0.5), "0s"),
        ])
        func `enforces non-negative values`(
            value: W3C.CSS.AnimationDuration,
            expected: String
        ) {
            #expect(value.description == expected)
        }

        @Test func `negative values clamp to zero`() {
            #expect(W3C.CSS.AnimationDuration.s(-10).description == "0s")
            #expect(W3C.CSS.AnimationDuration.ms(-1000).description == "0ms")
        }
    }
}

extension `AnimationDuration Tests` {
    @Suite
    struct `AnimationDuration - Time Objects` {
        @Test(arguments: [
            (W3C.CSS.Time.s(2.5), "2.5s"),
            (W3C.CSS.Time.ms(250), "250ms"),
            (W3C.CSS.Time.s(0), "0s"),
        ])
        func `renders Time objects correctly`(
            time: W3C.CSS.Time,
            expected: String
        ) {
            #expect(W3C.CSS.AnimationDuration.time(time).description == expected)
        }
    }
}

extension `AnimationDuration Tests` {
    @Suite
    struct `AnimationDuration - Global Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationDuration.inherit, "inherit"),
            (W3C.CSS.AnimationDuration.initial, "initial"),
            (W3C.CSS.AnimationDuration.revert, "revert"),
            (W3C.CSS.AnimationDuration.revertLayer, "revert-layer"),
            (W3C.CSS.AnimationDuration.unset, "unset"),
        ])
        func `renders global values correctly`(
            value: W3C.CSS.AnimationDuration,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationDuration Tests` {
    @Suite
    struct `AnimationDuration - Property Protocol` {
        @Test func `conforms to Property protocol`() {
            #expect(W3C.CSS.AnimationDuration.property == "animation-duration")
        }
    }
}

extension `AnimationDuration Tests` {
    @Suite
    struct `AnimationDuration - Edge Cases` {
        @Test func `handles very large durations`() {
            let largeDuration = W3C.CSS.AnimationDuration.s(999999)
            #expect(largeDuration.description == "999999s")
        }

        @Test func `handles very small durations`() {
            let smallDuration = W3C.CSS.AnimationDuration.ms(1)
            #expect(smallDuration.description == "1ms")
        }

        @Test func `handles fractional seconds`() {
            #expect(W3C.CSS.AnimationDuration.s(1.25).description == "1.25s")
            #expect(W3C.CSS.AnimationDuration.s(0.1).description == "0.1s")
        }

        @Test func `zero can be expressed in different units`() {
            #expect(W3C.CSS.AnimationDuration.s(0).description == "0s")
            #expect(W3C.CSS.AnimationDuration.ms(0).description == "0ms")
        }

        @Test func `auto is distinct from numeric values`() {
            #expect(W3C.CSS.AnimationDuration.auto.description != W3C.CSS.AnimationDuration.s(0).description)
        }
    }
}

extension `AnimationDuration Tests` {
    @Suite
    struct `AnimationDuration - CSS Property Usage` {
        @Test func `renders correctly in CSS rule`() {
            let css = "animation-duration: \(W3C.CSS.AnimationDuration.s(2))"
            #expect(css == "animation-duration: 2s")
        }

        @Test func `declaration renders complete property`() {
            let decl = W3C.CSS.AnimationDuration.ms(500).declaration
            #expect(decl.description == "animation-duration:500ms")
        }

        @Test func `auto renders correctly in CSS rule`() {
            let css = "animation-duration: \(W3C.CSS.AnimationDuration.auto)"
            #expect(css == "animation-duration: auto")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AnimationDuration - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.AnimationDuration.ms(Double(i))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `description generation 100K times`() {
            let duration = W3C.CSS.AnimationDuration.s(3)
            for _ in 0..<100_000 {
                _ = duration.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Time object creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.AnimationDuration.time(W3C.CSS.Time.s(Double(i)))
            }
        }
    }
}
