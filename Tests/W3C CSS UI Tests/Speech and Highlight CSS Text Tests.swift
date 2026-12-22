import Testing
import W3C_CSS
import W3C_CSS_UI
import W3C_CSS_Values

@Suite struct `Speech and Highlight CSS Text Tests` {
    @Test func `speak-as combines a mode and a punctuation`() {
        let spelled = W3C.CSS.SpeakAs(mode: .spellOut, punctuation: .noPunctuation)
        #expect(spelled.declaration.description == "speak-as:spell-out no-punctuation")
        let literal = W3C.CSS.SpeakAs(mode: .normal, punctuation: .literalPunctuation)
        #expect(literal.description == "literal-punctuation")
        let plain = W3C.CSS.SpeakAs(mode: .normal, punctuation: .auto)
        #expect(plain.description == "normal")
    }

    @Test func `a highlight colour with an opacity keeps its colour`() {
        let rgba = W3C.CSS.WebkitTapHighlightColor.alpha(.rgba(10, 20, 30, 1), opacity: 0.5)
        #expect(rgba.description == "rgba(10, 20, 30, 0.5)")
        let rgb = W3C.CSS.WebkitTapHighlightColor.alpha(.rgb(10, 20, 30), opacity: 2)
        #expect(rgb.description == "rgba(10, 20, 30, 1)")
        let named = W3C.CSS.WebkitTapHighlightColor.alpha(.named(.red), opacity: 0.5)
        #expect(named.description == "color-mix(in srgb, red 50%, transparent)")
    }
}
