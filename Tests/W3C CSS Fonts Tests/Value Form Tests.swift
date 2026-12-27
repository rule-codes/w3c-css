import Testing
import W3C
import W3C_CSS
import W3C_CSS_Color
import W3C_CSS_Fonts
import W3C_CSS_Syntax
import W3C_CSS_Text
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Value Form Tests` {
    @Test func `each width keyword has the percentage CSS gives it`() {
        let widths: [W3C.CSS.FontStretch.Keyword] = [
            .ultraCondensed, .extraCondensed, .condensed, .semiCondensed, .normal, .semiExpanded, .expanded, .extraExpanded, .ultraExpanded,
        ]
        #expect(widths.map(\.percentage) == [50, 62.5, 75, 87.5, 100, 112.5, 125, 150, 200])
    }

    @Test func `a source names the technology it needs`() {
        #expect(W3C.CSS.FontFace.Source.url("a.woff2", format: "woff2", tech: "variations").description == "url(\"a.woff2\") format(\"woff2\") tech(variations)")
    }

    @Test func `no features and no axes are normal`() {
        let features: KeyValuePairs<String, Int> = [:]
        #expect(W3C.CSS.FontFeatureSettings(features) == .normal)
        #expect(W3C.CSS.FontVariationSettings([:]) == .normal)
    }

    @Test func `the stylistic sets are 1 to 20`() {
        #expect(W3C.CSS.FontFeatureSettings.stylisticSet(0) == .normal)
        #expect(W3C.CSS.FontFeatureSettings.stylisticSet(1).description == "\"ss01\"")
        #expect(W3C.CSS.FontFeatureSettings.stylisticSet(20).description == "\"ss20\"")
        #expect(W3C.CSS.FontFeatureSettings.stylisticSet(21) == .normal)
    }

    @Test func `one East Asian variant is no list`() {
        #expect(W3C.CSS.FontVariantEastAsian([]) == .normal)
        #expect(W3C.CSS.FontVariantEastAsian([.ruby]) == .single(.ruby))
        #expect(W3C.CSS.FontVariantEastAsian([.jis78, .ruby]) == .combined([.jis78, .ruby]))
    }

    @Test func `a calculated width is written as its calculation`() {
        #expect(W3C.CSS.FontStretch.percentage(.substitution(.init("x"))).description == "var(--x)")
    }
}
