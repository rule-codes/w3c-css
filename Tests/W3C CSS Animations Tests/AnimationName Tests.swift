import Testing
import W3C_CSS_Shared

@testable import W3C_CSS_Animations

enum `AnimationName Tests` {}

extension `AnimationName Tests` {
    @Suite
    struct `AnimationName - Declaration` {
        @Test func `renders declaration correctly`() {
            #expect(W3C.CSS.AnimationName.none.declaration.description == "animation-name:none")
        }
    }
}

extension `AnimationName Tests` {
    @Suite
    struct `AnimationName - None Value` {
        @Test func `renders none value correctly`() {
            #expect(W3C.CSS.AnimationName.none.description == "none")
        }
    }
}

extension `AnimationName Tests` {
    @Suite
    struct `AnimationName - Keyframe Names` {
        @Test(arguments: [
            ("slide-in", "slide-in"),
            ("bounce", "bounce"),
            ("fade-out", "fade-out"),
            ("rotate", "rotate"),
        ])
        func `renders keyframe names correctly`(
            name: String,
            expected: String
        ) {
            #expect(W3C.CSS.AnimationName.keyframes(.init(name)).description == expected)
        }
    }
}

extension `AnimationName Tests` {
    @Suite
    struct `AnimationName - String Literals` {
        @Test(arguments: [
            ("slide-in", "slide-in"),
            ("bounce", "bounce"),
            ("none", "none"),
            ("fadeIn", "fadeIn"),
        ])
        func `works with string literals`(
            literal: String,
            expected: String
        ) {
            let name: W3C.CSS.AnimationName = W3C.CSS.AnimationName(stringLiteral: literal)
            #expect(name.description == expected)
        }
    }
}

extension `AnimationName Tests` {
    @Suite
    struct `AnimationName - Global Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationName.inherit, "inherit"),
            (W3C.CSS.AnimationName.initial, "initial"),
            (W3C.CSS.AnimationName.revert, "revert"),
            (W3C.CSS.AnimationName.revertLayer, "revert-layer"),
            (W3C.CSS.AnimationName.unset, "unset"),
        ])
        func `renders global values correctly`(
            value: W3C.CSS.AnimationName,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationName Tests` {
    @Suite
    struct `AnimationName - Property Protocol` {
        @Test func `conforms to Property protocol`() {
            #expect(W3C.CSS.AnimationName.property == "animation-name")
        }
    }
}

extension `AnimationName Tests` {
    @Suite
    struct `AnimationName - Edge Cases` {
        @Test func `none is distinct from quoted none`() {
            #expect(W3C.CSS.AnimationName.none.description == "none")
            let quoted: W3C.CSS.AnimationName = #""none""#
            #expect(quoted.description == #""none""#)
            #expect(W3C.CSS.AnimationName.none.description != quoted.description)
        }

        @Test func `handles hyphenated names`() {
            let name: W3C.CSS.AnimationName = "slide-in-from-left"
            #expect(name.description == "slide-in-from-left")
        }

        @Test func `handles camelCase names`() {
            let name: W3C.CSS.AnimationName = "fadeInOut"
            #expect(name.description == "fadeInOut")
        }

        @Test func `handles underscore names`() {
            let name: W3C.CSS.AnimationName = "fade_in"
            #expect(name.description == "fade_in")
        }

        @Test func `handles numeric suffixes`() {
            let name: W3C.CSS.AnimationName = "slide-in-1"
            #expect(name.description == "slide-in-1")
        }
    }
}

extension `AnimationName Tests` {
    @Suite
    struct `AnimationName - CSS Property Usage` {
        @Test func `renders correctly in CSS rule`() {
            let css = "animation-name: \(W3C.CSS.AnimationName.keyframes(.init("bounce")))"
            #expect(css == "animation-name: bounce")
        }

        @Test func `declaration renders complete property`() {
            let decl = W3C.CSS.AnimationName.keyframes(.init("slide-in")).declaration
            #expect(decl.description == "animation-name:slide-in")
        }

        @Test func `none renders correctly in CSS rule`() {
            let css = "animation-name: \(W3C.CSS.AnimationName.none)"
            #expect(css == "animation-name: none")
        }

        @Test func `multiple names can be combined in array notation`() {
            let names: [W3C.CSS.AnimationName] = ["slide-in", "fade-out", "bounce"]
            let css = names.map(\.description).joined(separator: ", ")
            #expect(css == "slide-in, fade-out, bounce")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AnimationName - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.AnimationName.keyframes(.init("animation-\(i)"))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `description generation 100K times`() {
            let name: W3C.CSS.AnimationName = "slide-in"
            for _ in 0..<100_000 {
                _ = name.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `string literal initialization 100K times`() {
            (0..<100_000).forEach { i in
                let _: W3C.CSS.AnimationName = W3C.CSS.AnimationName(stringLiteral: "animation-\(i)")
            }
        }
    }
}
