import Testing
import W3C_CSS
import W3C_CSS_Selectors
import W3C_CSS_Syntax
import W3C_CSS_Values

@Suite struct `At Rule CSS Text Tests` {
    @Test func `an import of a url`() {
        #expect(W3C.CSS.Import.url(W3C.CSSOM.Url("a.css")).description == #"@import url("a.css");"#)
    }

    @Test func `a namespace with and without a prefix`() {
        let svg = W3C.CSS.Namespace.URI.url("http://www.w3.org/2000/svg")
        #expect(W3C.CSS.Namespace.default(svg).description == #"@namespace url("http://www.w3.org/2000/svg");"#)
        #expect(W3C.CSS.Namespace.default(W3C.CSSOM.Url("u")).description == #"@namespace url("u");"#)
        #expect(W3C.CSS.Namespace.prefixed("svg", svg).description == #"@namespace svg url("http://www.w3.org/2000/svg");"#)
    }

    @Test func `syntax components use the plus and hash multipliers and the bar`() {
        typealias Syntax = W3C.CSS.Rule.Property.SyntaxType
        #expect(Syntax.oneOrMore(.length) == "<length>+")
        #expect(Syntax.list(.color) == "<color>#")
        #expect(Syntax.either(.length, .percentage) == "<length> | <percentage>")
        #expect(Syntax.any(.length, .percentage, .color) == "<length> | <percentage> | <color>")
    }

    @Test func `a registered property takes a typed initial value`() {
        let property = W3C.CSS.Rule.Property.define("--x")
        let color = property.initialValue(W3C.CSS.Color.named(.red))
        #expect(color.description == "@property --x { initial-value: red; }")
        let length = property.initialValue(W3C.CSS.Length.px(4))
        #expect(length.description == "@property --x { initial-value: 4px; }")
        let share = property.initialValue(W3C.CSS.LengthPercentage.percentage(50))
        #expect(share.description == "@property --x { initial-value: 50%; }")
    }

    @Test func `a scope with several roots`() {
        let scope = W3C.CSS.Rule.Scope.roots([.class("card"), .class("panel")])
        #expect(scope.prelude == "(.card, .panel)")
    }

    @Test func `a style rule nests its rules`() {
        let child = W3C.CSS.Rule.style(W3C.CSS.Selector.nesting.class("on"), [.init(name: "color", value: "blue")])
        #expect(child.description == "&.on { color: blue; }")

        let single = W3C.CSS.Rule.style(W3C.CSS.Selector.class("a"), [.init(name: "color", value: "red")], rules: [child])
        #expect(single.description == ".a { color: red;\n  &.on { color: blue; }\n}")

        let list = W3C.CSS.Selector.List([.class("a"), .class("b")])
        let grouped = W3C.CSS.Rule.style(list, [.init(name: "color", value: "red")], rules: [child])
        #expect(grouped.description == ".a, .b { color: red;\n  &.on { color: blue; }\n}")
    }
}
