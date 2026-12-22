import Testing
import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Lists
import W3C_CSS_Values

@Suite struct `List CSS Text Tests` {
    @Test func `counters write their name and value`() {
        let increments = W3C.CSS.CounterIncrement.counters([.init(name: "section", value: 2), .init(name: "page")])
        #expect(increments.declaration.description == "counter-increment:section 2 page")
        #expect(W3C.CSS.CounterIncrement.none.description == "none")
        #expect(W3C.CSS.CounterIncrement.counter("page").description == "page")
        #expect(W3C.CSS.CounterIncrement.counterWithValue("page", -1).description == "page -1")

        let sets = W3C.CSS.CounterSet.counters([.init(name: "section", value: 4), .init(name: "page")])
        #expect(sets.declaration.description == "counter-set:section 4 page")
        #expect(W3C.CSS.CounterSet.none.description == "none")
        #expect(W3C.CSS.CounterSet.counter("page").description == "page")
        #expect(W3C.CSS.CounterSet.counterWithValue("page", 7).description == "page 7")
    }

    @Test func `a reset counter may be reversed`() {
        let resets = W3C.CSS.CounterReset.counters([
            .init(name: "section", reversed: true, value: 3),
            .init(name: "figure", reversed: true),
            .init(name: "page", value: 1),
            .init(name: "note"),
        ])
        #expect(resets.declaration.description == "counter-reset:reversed(section) 3 reversed(figure) page 1 note")
        #expect(W3C.CSS.CounterReset.reversedCounter("item").description == "reversed(item)")
        #expect(W3C.CSS.CounterReset.reversedCounterWithValue("item", 5).description == "reversed(item) 5")
        #expect(W3C.CSS.CounterReset.counterWithValue("item", 0).description == "item 0")
    }

    @Test func `the list style shorthand`() {
        #expect(W3C.CSS.ListStyle.disc().description == "disc")
        #expect(W3C.CSS.ListStyle.disc(position: .inside).description == "disc inside")
        #expect(W3C.CSS.ListStyle.decimal().description == "decimal")
        #expect(W3C.CSS.ListStyle.decimal(position: .outside).description == "decimal outside")
        #expect(W3C.CSS.ListStyle.withImage(W3C.CSSOM.Url("dot.png")).description == #"url("dot.png")"#)
        #expect(W3C.CSS.ListStyle.none.declaration.description == "list-style:none")
    }

    @Test func `a list style image is an image or none`() {
        #expect(W3C.CSS.ListStyleImage.url(W3C.CSSOM.Url("dot.png")).description == #"url("dot.png")"#)
        let gradient = W3C.CSS.ListStyleImage.linearGradient([.named(.red), .named(.blue)])
        #expect(gradient.declaration.description == "list-style-image:linear-gradient(red, blue)")
        #expect(W3C.CSS.ListStyleImage.none.description == "none")
    }

    @Test func `list style positions and types`() {
        let positions: [W3C.CSS.ListStylePosition] = [.inside, .outside, .global(.inherit)]
        #expect(positions.map(\.description) == ["inside", "outside", "inherit"])

        let types: [W3C.CSS.ListStyleType] = [
            .none, .disc, .circle, .square, .decimal, .decimalLeadingZero, .lowerRoman, .upperRoman, .lowerAlpha,
            .upperAlpha, .lowerLatin, .upperLatin, .armenian, .georgian, .hebrew, .hiragana, .hiraganaIroha,
            .katakana, .katakanaIroha, .cjkIdeographic, .simp, .khmer, .thai, .string("-"), .custom("thumbs"),
            .global(.unset),
        ]
        #expect(
            types.map(\.description).joined(separator: " ")
                == #"none disc circle square decimal decimal-leading-zero lower-roman upper-roman lower-alpha upper-alpha lower-latin upper-latin armenian georgian hebrew hiragana hiragana-iroha katakana katakana-iroha cjk-ideographic simp-chinese-formal khmer thai "-" thumbs unset"#
        )
    }
}
