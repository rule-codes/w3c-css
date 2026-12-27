import Testing
import W3C_CSS
import W3C_CSS_Containment
import W3C_CSS_Lists
import W3C_CSS_Syntax
import W3C_CSS_Values

@Suite struct `Value Form Tests` {
    @Test func `conditions of one kind join without parentheses`() {
        let first: W3C.CSS.Container.Condition = .aspectRatio(.equalTo(1, 2))
        let second: W3C.CSS.Container.Condition = .aspectRatio(.lessThan(3, 4))
        let third: W3C.CSS.Container.Condition = .aspectRatio(.lessThanOrEqual(5, 6))
        let container = W3C.CSS.Container(nil, first)
        let all = "(aspect-ratio = 1 / 2) and (aspect-ratio < 3 / 4) and (aspect-ratio <= 5 / 6)"
        let any = "(aspect-ratio = 1 / 2) or (aspect-ratio < 3 / 4) or (aspect-ratio <= 5 / 6)"
        #expect(container.and(second).and(third).prelude == all)
        #expect(container.and(.and([second, third])).prelude == all)
        #expect(container.and(second).and(.and([third])).prelude == all)
        #expect(container.or(second).or(third).prelude == any)
        #expect(container.or(.or([second, third])).prelude == any)
        #expect(container.or(second).or(.or([third])).prelude == any)
    }

    @Test func `a list of one condition is that condition`() {
        #expect(W3C.CSS.Container.Condition.not(.and([.aspectRatio(.equalTo(1, 2))])).description == "not (aspect-ratio = 1 / 2)")
    }

    @Test func `content is an image, a counter, an attribute or a list`() {
        #expect(W3C.CSS.Content.image("a.png").description == "url(\"a.png\")")
        #expect(W3C.CSS.Content.counter(name: "a").description == "counter(a)")
        #expect(W3C.CSS.Content.counter(name: "a", style: .disc).description == "counter(a, disc)")
        #expect(W3C.CSS.Content.counters(name: "a", separator: ".", style: .disc).description == "counters(a, \".\", disc)")
        #expect(W3C.CSS.Content.attr(name: "title").description == "attr(title)")
        #expect(W3C.CSS.Content.list([.openQuote, .attr(name: "title")]).description == "open-quote attr(title)")
    }
}
