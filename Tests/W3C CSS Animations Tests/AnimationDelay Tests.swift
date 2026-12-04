import Testing
import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Animations

enum `AnimationDelay Tests` {}

extension `AnimationDelay Tests` {
    @Suite
    struct `AnimationDelay - Declaration` {
        @Test func `renders declaration correctly`() {
            #expect(W3C.CSS.AnimationDelay.s(2).declaration.description == "animation-delay:2s")
        }
    }
}

extension `AnimationDelay Tests` {
    @Suite
    struct `AnimationDelay - Time Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationDelay.s(2), "2s"),
            (W3C.CSS.AnimationDelay.ms(500), "500ms"),
            (W3C.CSS.AnimationDelay.s(-1), "-1s"),
            (W3C.CSS.AnimationDelay.zero, "0s"),
        ])
        func `renders time values correctly`(
            value: W3C.CSS.AnimationDelay,
            expected: String
        ) {
            #expect(value.description == expected)
        }

        @Test func `zero constant has correct value`() {
            #expect(W3C.CSS.AnimationDelay.zero.description == "0s")
        }

        @Test func `supports negative delays`() {
            #expect(W3C.CSS.AnimationDelay.s(-2.5).description == "-2.5s")
            #expect(W3C.CSS.AnimationDelay.ms(-100).description == "-100ms")
        }
    }
}

extension `AnimationDelay Tests` {
    @Suite
    struct `AnimationDelay - Time Objects` {
        @Test(arguments: [
            (W3C.CSS.Time.s(3.5), "3.5s"),
            (W3C.CSS.Time.ms(250), "250ms"),
            (W3C.CSS.Time.s(0), "0s"),
            (W3C.CSS.Time.ms(-500), "-500ms"),
        ])
        func `renders Time objects correctly`(
            time: W3C.CSS.Time,
            expected: String
        ) {
            #expect(W3C.CSS.AnimationDelay.time(time).description == expected)
        }
    }
}

extension `AnimationDelay Tests` {
    @Suite
    struct `AnimationDelay - Global Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationDelay.inherit, "inherit"),
            (W3C.CSS.AnimationDelay.initial, "initial"),
            (W3C.CSS.AnimationDelay.revert, "revert"),
            (W3C.CSS.AnimationDelay.revertLayer, "revert-layer"),
            (W3C.CSS.AnimationDelay.unset, "unset"),
        ])
        func `renders global values correctly`(
            value: W3C.CSS.AnimationDelay,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationDelay Tests` {
    @Suite
    struct `AnimationDelay - Property Protocol` {
        @Test func `conforms to Property protocol`() {
            #expect(W3C.CSS.AnimationDelay.property == "animation-delay")
        }
    }
}

extension `AnimationDelay Tests` {
    @Suite
    struct `AnimationDelay - Edge Cases` {
        @Test func `handles very large delays`() {
            let largeDelay = W3C.CSS.AnimationDelay.s(999999)
            #expect(largeDelay.description == "999999s")
        }

        @Test func `handles very small delays`() {
            let smallDelay = W3C.CSS.AnimationDelay.ms(1)
            #expect(smallDelay.description == "1ms")
        }

        @Test func `handles fractional seconds`() {
            #expect(W3C.CSS.AnimationDelay.s(0.5).description == "0.5s")
            #expect(W3C.CSS.AnimationDelay.s(1.25).description == "1.25s")
        }

        @Test func `zero can be expressed in different units`() {
            #expect(W3C.CSS.AnimationDelay.s(0).description == "0s")
            #expect(W3C.CSS.AnimationDelay.ms(0).description == "0ms")
        }
    }
}

extension `AnimationDelay Tests` {
    @Suite
    struct `AnimationDelay - CSS Property Usage` {
        @Test func `renders correctly in CSS rule`() {
            let css = "animation-delay: \(W3C.CSS.AnimationDelay.s(1))"
            #expect(css == "animation-delay: 1s")
        }

        @Test func `declaration renders complete property`() {
            let decl = W3C.CSS.AnimationDelay.ms(500).declaration
            #expect(decl.description == "animation-delay:500ms")
        }

        @Test func `negative delay renders correctly`() {
            let css = "animation-delay: \(W3C.CSS.AnimationDelay.s(-0.5))"
            #expect(css == "animation-delay: -0.5s")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AnimationDelay - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.AnimationDelay.ms(Double(i))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `description generation 100K times`() {
            let delay = W3C.CSS.AnimationDelay.s(2)
            for _ in 0..<100_000 {
                _ = delay.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Time object creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.AnimationDelay.time(W3C.CSS.Time.s(Double(i)))
            }
        }
    }
}
