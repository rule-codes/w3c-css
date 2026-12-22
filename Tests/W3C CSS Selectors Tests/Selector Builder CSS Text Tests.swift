import Testing
import W3C_CSS
import W3C_CSS_Selectors

@Suite struct `Selector Builder CSS Text Tests` {
    typealias Selector = W3C.CSS.Selector

    @Test func `where and the nth pseudo-classes wrap their argument`() {
        let headings: Selector.List = [.type("h1"), .type("h2")]
        #expect(Selector.Pseudo.Class.where(headings).description == ":where(h1, h2)")
        #expect(Selector.Pseudo.Class.nthLastChild(.odd).description == ":nth-last-child(2n+1)")
        #expect(Selector.Pseudo.Class.nthOfType(.even).description == ":nth-of-type(2n)")
        #expect(Selector.Pseudo.Class.nthLastOfType(3).description == ":nth-last-of-type(3)")
    }

    @Test func `a relative selector writes its combinator first unless it is descendant`() {
        let item = Selector.type("li")
        #expect(Selector.Relative.descendant(item).description == "li")
        #expect(Selector.Relative(.descendant, item).description == "li")
        #expect(Selector.Relative.child(item).description == "> li")
        #expect(Selector.Relative.subsequent(item).description == "~ li")
    }

    @Test func `attribute and id selectors`() {
        let words = W3C.CSS.AttributeSelector(attribute: "data-kind", value: "new", operator: .wordMatch)
        #expect(Selector.attribute(words).description == #"[data-kind~="new"]"#)
        #expect(Selector.type("div").id("main").description == "div#main")
        #expect(Selector.type("a").attribute(words).description == #"a[data-kind~="new"]"#)
        #expect(Selector.type("input").attribute("type", .equal, "text").description == #"input[type="text"]"#)
    }

    @Test func `where appended to a selector lists its arguments`() {
        let selector = Selector.type("a").where(.class("primary"), .class("secondary"))
        #expect(selector.description == "a:where(.primary, .secondary)")
    }

    @Test func `an attribute name alone selects its presence`() {
        #expect(Selector.attribute("href").description == "[href]")
    }
}
