import Testing
import W3C_CSS_Selectors
import W3C_CSS_Shared
import W3C_CSS_Syntax

@Suite struct `Stylesheet Tests` {
    static let hidden = W3C.CSS.Declaration(name: "display", value: "none")
    static let red = W3C.CSS.Declaration(name: "color", value: "red")

    @Test func `a style rule writes its declarations in the order given, repeats included`() {
        let top = W3C.CSS.Declaration(name: "top", value: "72px")
        let anchored = W3C.CSS.Declaration(name: "top", value: "anchor(bottom)")
        let rule = W3C.CSS.Rule.style(.class("sheet"), [top, anchored])
        #expect(rule.description == ".sheet { top: 72px; top: anchor(bottom); }")
    }

    @Test func `a stylesheet keeps its rules in source order, at-rules in place`() {
        let sheet: W3C.CSS.Stylesheet = [
            .style(.type("a"), [Self.red]),
            .at(.init("media", "(min-width:761px)", .rules([.style(.type("a"), [Self.hidden])]))),
            .style(.type("b"), [Self.red]),
        ]
        #expect(sheet.description == "a { color: red; }\n@media (min-width:761px) {\n  a { display: none; }\n}\nb { color: red; }")
    }

    @Test func `an at-rule without a block ends in a semicolon, and one with declarations holds them`() {
        #expect(W3C.CSS.Rule.At("layer", "base").description == "@layer base;")
        let transition = W3C.CSS.Rule.At("view-transition", "", .declarations([W3C.CSS.Declaration(name: "navigation", value: "auto")]))
        #expect(transition.description == "@view-transition { navigation: auto; }")
    }

    @Test func `a keyframe is a qualified rule inside its at-rule`() {
        let frames = W3C.CSS.Rule.At("keyframes", "arrive", .rules([.qualified(.init("from", [W3C.CSS.Declaration(name: "opacity", value: "0")]))]))
        #expect(frames.description == "@keyframes arrive {\n  from { opacity: 0; }\n}")
    }

    @Test func `a style rule writes its nested rules after its declarations, indented`() {
        let hovered = W3C.CSS.Rule.qualified(.init("&:hover", [Self.hidden]))
        let dark = W3C.CSS.Rule.at(.init("media", "(prefers-color-scheme: dark)", .declarations([Self.hidden])))
        let rule = W3C.CSS.Rule.style(.type("a"), [Self.red], rules: [hovered, dark])
        #expect(
            rule.description
                == "a { color: red;\n  &:hover { display: none; }\n  @media (prefers-color-scheme: dark) { display: none; }\n}"
        )
    }

    @Test func `an important declaration is marked once`() {
        #expect(Self.hidden.important.description == "display:none!important")
        #expect(Self.hidden.important.important.description == "display:none!important")
    }
}

extension W3C.CSS.Rule {
    @Suite struct Serialization {
        @Test func `an empty style rule and an important declaration`() {
            let important = W3C.CSS.Declaration(name: "color", value: "red", isImportant: true)
            #expect(W3C.CSS.Rule.style(.type("a"), []).description == "a { }")
            #expect(W3C.CSS.Rule.style(.type("a"), [important]).description == "a { color: red !important; }")
        }

        @Test func `nested group rules indent every line`() {
            let inner = W3C.CSS.Rule.at(.init("supports", "(display: grid)", .rules([.style(.type("a"), [`Stylesheet Tests`.red])])))
            let outer = W3C.CSS.Rule.at(.init("media", "print", .rules([inner])))
            #expect(outer.description == "@media print {\n  @supports (display: grid) {\n    a { color: red; }\n  }\n}")
        }

        @Test func `statements end in a semicolon`() {
            #expect(W3C.CSS.Import("a.css").layer("base").description == #"@import url("a.css") layer(base);"#)
            #expect(W3C.CSS.Namespace.prefixed("svg", W3C.CSS.Namespace.CommonNamespaces.svg).description == #"@namespace svg url("http://www.w3.org/2000/svg");"#)
            #expect(W3C.CSS.CharSet.utf8.description == #"@charset "UTF-8";"#)
        }

        @Test func `a custom property rule keeps its descriptors in order, escaped`() {
            let property = W3C.CSS.Rule.Property.define("--gap").syntax(.length).inherits(.notInherited).initialValue("0px")
            #expect(property.description == #"@property --gap { syntax: "<length>"; inherits: false; initial-value: 0px; }"#)
        }

        @Test func `a scope prelude holds its roots and limits`() {
            #expect(W3C.CSS.Rule.Scope.root(.class("card")).limit(.class("content")).prelude == "(.card) to (.content)")
        }
    }
}
