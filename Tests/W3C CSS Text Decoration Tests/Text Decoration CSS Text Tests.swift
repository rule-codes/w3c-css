import Testing
import W3C_CSS
import W3C_CSS_Text_Decoration
import W3C_CSS_Values

@Suite struct `Text Decoration CSS Text Tests` {
    @Test func `skip and line keywords`() {
        let skips: [W3C.CSS.TextDecorationSkipValue] = [
            .none, .auto, .objects, .spaces, .leadingSpaces, .trailingSpaces, .edges, .boxDecoration,
        ]
        #expect(
            skips.map(\.description)
                == ["none", "auto", "objects", "spaces", "leading-spaces", "trailing-spaces", "edges", "box-decoration"]
        )
        let lines: [W3C.CSS.TextDecorationLineValue] = [
            .none, .underline, .overline, .lineThrough, .blink, .spellingError, .grammarError,
        ]
        #expect(
            lines.map(\.description)
                == ["none", "underline", "overline", "line-through", "blink", "spelling-error", "grammar-error"]
        )
    }

    @Test func `the longhands write their keywords or values`() {
        #expect(W3C.CSS.TextDecorationColor.color(.named(.red)).description == "red")
        #expect(W3C.CSS.TextDecorationColor.global(.inherit).description == "inherit")

        #expect(W3C.CSS.TextDecorationLine.value(.underline).description == "underline")
        #expect(W3C.CSS.TextDecorationLine.values([.underline, .overline]).description == "underline overline")

        #expect(W3C.CSS.TextDecorationSkip.value(.objects).description == "objects")
        #expect(W3C.CSS.TextDecorationSkip.values([.objects, .edges]).description == "objects edges")

        let ink: [W3C.CSS.TextDecorationSkipInk] = [.auto, .none, .all, .global(.unset)]
        #expect(ink.map(\.description) == ["auto", "none", "all", "unset"])

        let styles: [W3C.CSS.TextDecorationStyle] = [.solid, .double, .dotted, .dashed, .wavy, .global(.initial)]
        #expect(styles.map(\.description) == ["solid", "double", "dotted", "dashed", "wavy", "initial"])

        #expect(W3C.CSS.TextDecorationThickness.auto.description == "auto")
        #expect(W3C.CSS.TextDecorationThickness.fromFont.description == "from-font")
        #expect(W3C.CSS.TextDecorationThickness.lengthPercentage(.px(2)).description == "2px")
        #expect(W3C.CSS.TextDecorationThickness.global(.revert).description == "revert")
    }

    @Test func `a decoration value writes its parts`() {
        let one = W3C.CSS.TextDecorationValue(W3C.CSS.TextDecorationLine.value(.underline), style: .dotted)
        #expect(one.description == "dotted underline")
        let two = W3C.CSS.TextDecorationValue([W3C.CSS.TextDecorationLine.value(.underline), .value(.overline)], color: .named(.red))
        #expect(two.description == "underline overline red")
        #expect(W3C.CSS.TextDecoration.decoration(two).declaration.description == "text-decoration:underline overline red")
        #expect(W3C.CSS.TextDecoration.none.description == "none")
    }

    @Test func `each line has a shorthand with style, colour and thickness`() {
        let underline = W3C.CSS.TextDecoration.underline(style: .wavy, color: .named(.red), thickness: .px(2))
        #expect(underline.description == "wavy underline red 2px")
        #expect(W3C.CSS.TextDecoration.overline(style: .dashed).description == "dashed overline")
        #expect(W3C.CSS.TextDecoration.lineThrough(color: .named(.blue)).description == "line-through blue")
        #expect(W3C.CSS.TextDecoration.blink(style: .solid).description == "solid blink")
        #expect(W3C.CSS.TextDecoration.spellingError(style: .wavy).description == "wavy spelling-error")
        #expect(W3C.CSS.TextDecoration.grammarError(style: .dotted).description == "dotted grammar-error")
    }
}
