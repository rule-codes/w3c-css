import Testing
import W3C
import W3C_CSS
import W3C_CSS_Color
import W3C_CSS_Fonts
import W3C_CSS_Syntax
import W3C_CSS_Text
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Value Text Tests` {
    @Test func `FontFeatureSettings is written as CSS spells it`() {
        let values: [W3C.CSS.FontFeatureSettings] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `FontKerning is written as CSS spells it`() {
        let values: [W3C.CSS.FontKerning] = [.auto, .none, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "none", "inherit"])
    }

    @Test func `FontLanguageOverride is written as CSS spells it`() {
        let values: [W3C.CSS.FontLanguageOverride] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `FontOpticalSizing is written as CSS spells it`() {
        let values: [W3C.CSS.FontOpticalSizing] = [.none, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "inherit"])
    }

    @Test func `FontPalette is written as CSS spells it`() {
        let values: [W3C.CSS.FontPalette] = [.normal, .dark, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "dark", "inherit"])
    }

    @Test func `FontSize is written as CSS spells it`() {
        let values: [W3C.CSS.FontSize] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `FontSizeAdjust is written as CSS spells it`() {
        let values: [W3C.CSS.FontSizeAdjust] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `FontSmooth is written as CSS spells it`() {
        let values: [W3C.CSS.FontSmooth] = [.auto, .always, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "always", "inherit"])
    }

    @Test func `FontStretch is written as CSS spells it`() {
        let values: [W3C.CSS.FontStretch] = [.percentage(50), .global(.inherit)]
        #expect(values.map(\.description) == ["50%", "inherit"])
    }

    @Test func `FontStyle is written as CSS spells it`() {
        let values: [W3C.CSS.FontStyle] = [.normal, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "inherit"])
    }

    @Test func `FontSynthesis is written as CSS spells it`() {
        let values: [W3C.CSS.FontSynthesis] = [.none, .weight, .style, .position, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "weight", "style", "position", "inherit"])
    }

    @Test func `FontSynthesisPosition is written as CSS spells it`() {
        let values: [W3C.CSS.FontSynthesisPosition] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `FontSynthesisSmallCaps is written as CSS spells it`() {
        let values: [W3C.CSS.FontSynthesisSmallCaps] = [.none, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "inherit"])
    }

    @Test func `FontSynthesisStyle is written as CSS spells it`() {
        let values: [W3C.CSS.FontSynthesisStyle] = [.none, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "inherit"])
    }

    @Test func `FontSynthesisWeight is written as CSS spells it`() {
        let values: [W3C.CSS.FontSynthesisWeight] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `FontVariant is written as CSS spells it`() {
        let values: [W3C.CSS.FontVariant] = [.normal, .none, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "none", "inherit"])
    }

    @Test func `FontVariantAlternates is written as CSS spells it`() {
        let values: [W3C.CSS.FontVariantAlternates] = [.normal, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "inherit"])
    }

    @Test func `FontVariantCaps is written as CSS spells it`() {
        let values: [W3C.CSS.FontVariantCaps] = [.normal, .smallCaps, .allSmallCaps, .petiteCaps, .allPetiteCaps, .unicase, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "small-caps", "all-small-caps", "petite-caps", "all-petite-caps", "unicase", "inherit"])
    }

    @Test func `FontVariantEastAsian is written as CSS spells it`() {
        let values: [W3C.CSS.FontVariantEastAsian] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `FontVariantEmoji is written as CSS spells it`() {
        let values: [W3C.CSS.FontVariantEmoji] = [.normal, .text, .emoji, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "text", "emoji", "inherit"])
    }

    @Test func `FontVariantLigatures is written as CSS spells it`() {
        let values: [W3C.CSS.FontVariantLigatures] = [.none, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "inherit"])
    }

    @Test func `FontVariantNumeric is written as CSS spells it`() {
        let values: [W3C.CSS.FontVariantNumeric] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `FontVariantPosition is written as CSS spells it`() {
        let values: [W3C.CSS.FontVariantPosition] = [.normal, .sub, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "sub", "inherit"])
    }

    @Test func `FontVariationSettings is written as CSS spells it`() {
        let values: [W3C.CSS.FontVariationSettings] = [.normal, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "inherit"])
    }

    @Test func `FontWeight is written as CSS spells it`() {
        let values: [W3C.CSS.FontWeight] = [.normal, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "inherit"])
    }

    @Test func `MozOsxFontSmoothing is written as CSS spells it`() {
        let values: [W3C.CSS.MozOsxFontSmoothing] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `WebkitFontSmoothing is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitFontSmoothing] = [.auto, .none, .antialiased, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "none", "antialiased", "inherit"])
    }
}
