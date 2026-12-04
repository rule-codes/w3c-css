import Testing
import W3C_CSS_Shared

@testable import W3C_CSS_Alignment

enum `AlignSelf Tests` {}

extension `AlignSelf Tests` {
    @Suite
    struct `AlignSelf - Property Protocol` {
        @Test func `align-self property name is correct`() {
            #expect(W3C.CSS.AlignSelf.property == "align-self")
        }
    }
}

extension `AlignSelf Tests` {
    @Suite
    struct `AlignSelf - Declaration Rendering` {
        @Test(arguments: [
            (W3C.CSS.AlignSelf.auto, "align-self:auto"),
            (W3C.CSS.AlignSelf.normal, "align-self:normal"),
            (W3C.CSS.AlignSelf.center, "align-self:center"),
            (W3C.CSS.AlignSelf.baseline, "align-self:baseline"),
            (W3C.CSS.AlignSelf.safe(.center), "align-self:safe center"),
        ])
        func `declaration renders correctly`(
            value: W3C.CSS.AlignSelf,
            expected: String
        ) {
            #expect(value.declaration.description == expected)
        }
    }
}

extension `AlignSelf Tests` {
    @Suite
    struct `AlignSelf - Auto Value` {
        @Test func `auto value renders correctly`() {
            #expect(W3C.CSS.AlignSelf.auto.description == "auto")
        }
    }
}

extension `AlignSelf Tests` {
    @Suite
    struct `AlignSelf - Normal and Stretch Values` {
        @Test(arguments: [
            (W3C.CSS.AlignSelf.normal, "normal"),
            (W3C.CSS.AlignSelf.stretch, "stretch"),
        ])
        func `normal and stretch values render correctly`(
            value: W3C.CSS.AlignSelf,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignSelf Tests` {
    @Suite
    struct `AlignSelf - Anchor Center Value` {
        @Test func `anchor-center value renders correctly`() {
            #expect(W3C.CSS.AlignSelf.anchorCenter.description == "anchor-center")
        }
    }
}

extension `AlignSelf Tests` {
    @Suite
    struct `AlignSelf - Baseline Positions` {
        @Test(arguments: [
            (W3C.CSS.AlignSelf.baseline, "baseline"),
            (W3C.CSS.AlignSelf.firstBaseline, "first baseline"),
            (W3C.CSS.AlignSelf.lastBaseline, "last baseline"),
        ])
        func `baseline positions render correctly`(
            value: W3C.CSS.AlignSelf,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignSelf Tests` {
    @Suite
    struct `AlignSelf - Self Position Values` {
        @Test(arguments: [
            (W3C.CSS.AlignSelf.center, "center"),
            (W3C.CSS.AlignSelf.start, "start"),
            (W3C.CSS.AlignSelf.end, "end"),
            (W3C.CSS.AlignSelf.selfStart, "self-start"),
            (W3C.CSS.AlignSelf.selfEnd, "self-end"),
            (W3C.CSS.AlignSelf.flexStart, "flex-start"),
            (W3C.CSS.AlignSelf.flexEnd, "flex-end"),
        ])
        func `self position values render correctly`(
            value: W3C.CSS.AlignSelf,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignSelf Tests` {
    @Suite
    struct `AlignSelf - Overflow Position with Safe` {
        @Test(arguments: [
            (W3C.CSS.AlignSelf.safe(.center), "safe center"),
            (W3C.CSS.AlignSelf.safe(.start), "safe start"),
            (W3C.CSS.AlignSelf.safe(.end), "safe end"),
            (W3C.CSS.AlignSelf.safe(.flexEnd), "safe flex-end"),
            (W3C.CSS.AlignSelf.safe(.selfStart), "safe self-start"),
            (W3C.CSS.AlignSelf.safe(.selfEnd), "safe self-end"),
            (W3C.CSS.AlignSelf.safe(.flexStart), "safe flex-start"),
        ])
        func `safe overflow with self positions renders correctly`(
            value: W3C.CSS.AlignSelf,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignSelf Tests` {
    @Suite
    struct `AlignSelf - Overflow Position with Unsafe` {
        @Test(arguments: [
            (W3C.CSS.AlignSelf.unsafe(.start), "unsafe start"),
            (W3C.CSS.AlignSelf.unsafe(.center), "unsafe center"),
            (W3C.CSS.AlignSelf.unsafe(.flexEnd), "unsafe flex-end"),
            (W3C.CSS.AlignSelf.unsafe(.selfStart), "unsafe self-start"),
            (W3C.CSS.AlignSelf.unsafe(.selfEnd), "unsafe self-end"),
        ])
        func `unsafe overflow with self positions renders correctly`(
            value: W3C.CSS.AlignSelf,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignSelf Tests` {
    @Suite
    struct `AlignSelf - Global Values` {
        @Test(arguments: [
            (W3C.CSS.AlignSelf.inherit, "inherit"),
            (W3C.CSS.AlignSelf.initial, "initial"),
            (W3C.CSS.AlignSelf.revert, "revert"),
            (W3C.CSS.AlignSelf.revertLayer, "revert-layer"),
            (W3C.CSS.AlignSelf.unset, "unset"),
        ])
        func `global values render correctly`(
            value: W3C.CSS.AlignSelf,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AlignSelf Tests` {
    @Suite
    struct `AlignSelf - Edge Cases` {
        @Test func `all self position values with safe overflow`() {
            let positions: [(W3C.CSS.AlignSelf, String)] = [
                (.safe(.center), "safe center"),
                (.safe(.start), "safe start"),
                (.safe(.end), "safe end"),
                (.safe(.selfStart), "safe self-start"),
                (.safe(.selfEnd), "safe self-end"),
                (.safe(.flexStart), "safe flex-start"),
                (.safe(.flexEnd), "safe flex-end"),
            ]

            for (value, expected) in positions {
                #expect(value.description == expected)
            }
        }

        @Test func `all self position values with unsafe overflow`() {
            let positions: [(W3C.CSS.AlignSelf, String)] = [
                (.unsafe(.center), "unsafe center"),
                (.unsafe(.start), "unsafe start"),
                (.unsafe(.end), "unsafe end"),
                (.unsafe(.selfStart), "unsafe self-start"),
                (.unsafe(.selfEnd), "unsafe self-end"),
                (.unsafe(.flexStart), "unsafe flex-start"),
                (.unsafe(.flexEnd), "unsafe flex-end"),
            ]

            for (value, expected) in positions {
                #expect(value.description == expected)
            }
        }

        @Test func `auto differs from normal`() {
            #expect(W3C.CSS.AlignSelf.auto.description != W3C.CSS.AlignSelf.normal.description)
            #expect(W3C.CSS.AlignSelf.auto.description == "auto")
            #expect(W3C.CSS.AlignSelf.normal.description == "normal")
        }
    }
}

extension `AlignSelf Tests` {
    @Suite
    struct `AlignSelf - CSS Property Usage` {
        @Test func `align-self renders correctly in flexbox context`() {
            let css = "align-self: \(W3C.CSS.AlignSelf.center)"
            #expect(css == "align-self: center")
        }

        @Test func `align-self renders correctly with auto`() {
            let css = "align-self: \(W3C.CSS.AlignSelf.auto)"
            #expect(css == "align-self: auto")
        }

        @Test func `align-self renders correctly in grid context`() {
            let css = "align-self: \(W3C.CSS.AlignSelf.start)"
            #expect(css == "align-self: start")
        }

        @Test func `align-self renders correctly with safe overflow`() {
            let css = "align-self: \(W3C.CSS.AlignSelf.safe(.center))"
            #expect(css == "align-self: safe center")
        }

        @Test func `align-self renders correctly with anchor-center`() {
            let css = "align-self: \(W3C.CSS.AlignSelf.anchorCenter)"
            #expect(css == "align-self: anchor-center")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AlignSelf - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `align-self creation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.AlignSelf.center
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `align-self description rendering 100K times`() {
            let value = W3C.CSS.AlignSelf.safe(.center)
            for _ in 0..<100_000 {
                _ = value.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `align-self declaration rendering 100K times`() {
            let value = W3C.CSS.AlignSelf.auto
            for _ in 0..<100_000 {
                _ = value.declaration.description
            }
        }
    }
}
