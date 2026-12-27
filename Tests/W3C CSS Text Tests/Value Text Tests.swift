import Testing
import W3C
import W3C_CSS
import W3C_CSS_Text
import W3C_CSS_Values

@Suite struct `Value Text Tests` {
    @Test func `HangingPunctuation is written as CSS spells it`() {
        let values: [W3C.CSS.HangingPunctuation] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `HyphenateCharacter is written as CSS spells it`() {
        let values: [W3C.CSS.HyphenateCharacter] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `HyphenateLimitChars is written as CSS spells it`() {
        let values: [W3C.CSS.HyphenateLimitChars] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `Hyphens is written as CSS spells it`() {
        let values: [W3C.CSS.Hyphens] = [.none, .auto, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "auto", "inherit"])
    }

    @Test func `InitialLetter is written as CSS spells it`() {
        let values: [W3C.CSS.InitialLetter] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `LetterSpacing is written as CSS spells it`() {
        let values: [W3C.CSS.LetterSpacing] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `LetterSpacingEastAsian is written as CSS spells it`() {
        let values: [W3C.CSS.LetterSpacingEastAsian] = [.normal, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "inherit"])
    }

    @Test func `LineBreak is written as CSS spells it`() {
        let values: [W3C.CSS.LineBreak] = [.auto, .loose, .normal, .strict, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "loose", "normal", "strict", "inherit"])
    }

    @Test func `LineClamp is written as CSS spells it`() {
        let values: [W3C.CSS.LineClamp] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `LineHeight is written as CSS spells it`() {
        let values: [W3C.CSS.LineHeight] = [.lengthPercentage(.px(4)), .global(.inherit)]
        #expect(values.map(\.description) == ["4px", "inherit"])
    }

    @Test func `LineHeightStep is written as CSS spells it`() {
        let values: [W3C.CSS.LineHeightStep] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `MathDepth is written as CSS spells it`() {
        let values: [W3C.CSS.MathDepth] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `MathShift is written as CSS spells it`() {
        let values: [W3C.CSS.MathShift] = [.normal, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "inherit"])
    }

    @Test func `MathStyle is written as CSS spells it`() {
        let values: [W3C.CSS.MathStyle] = [.normal, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "inherit"])
    }

    @Test func `PunctuationWrap is written as CSS spells it`() {
        let values: [W3C.CSS.PunctuationWrap] = [.none, .hangingInitial, .hangingFinal, .allowEnd, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "hanging-initial", "hanging-final", "allow-end", "inherit"])
    }

    @Test func `RubyAlign is written as CSS spells it`() {
        let values: [W3C.CSS.RubyAlign] = [.start, .center, .spaceAround, .global(.inherit)]
        #expect(values.map(\.description) == ["start", "center", "space-around", "inherit"])
    }

    @Test func `RubyPosition is written as CSS spells it`() {
        let values: [W3C.CSS.RubyPosition] = [.over, .under, .alternate, .alternateOver, .interCharacter, .global(.inherit)]
        #expect(values.map(\.description) == ["over", "under", "alternate", "alternate over", "inter-character", "inherit"])
    }

    @Test func `TabSize is written as CSS spells it`() {
        let values: [W3C.CSS.TabSize] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TextAlign is written as CSS spells it`() {
        let values: [W3C.CSS.TextAlign] = [.start, .end, .left, .right, .center, .justify, .global(.inherit)]
        #expect(values.map(\.description) == ["start", "end", "left", "right", "center", "justify", "inherit"])
    }

    @Test func `TextAlignLast is written as CSS spells it`() {
        let values: [W3C.CSS.TextAlignLast] = [.start, .end, .left, .right, .center, .justify, .matchParent, .global(.inherit)]
        #expect(values.map(\.description) == ["start", "end", "left", "right", "center", "justify", "match-parent", "inherit"])
    }

    @Test func `TextAnchor is written as CSS spells it`() {
        let values: [W3C.CSS.TextAnchor] = [.start, .end, .global(.inherit)]
        #expect(values.map(\.description) == ["start", "end", "inherit"])
    }

    @Test func `TextAutospace is written as CSS spells it`() {
        let values: [W3C.CSS.TextAutospace] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TextBox is written as CSS spells it`() {
        let values: [W3C.CSS.TextBox] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TextBoxEdge is written as CSS spells it`() {
        let values: [W3C.CSS.TextBoxEdge] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TextBoxTrim is written as CSS spells it`() {
        let values: [W3C.CSS.TextBoxTrim] = [.none, .trimEnd, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "trim-end", "inherit"])
    }

    @Test func `TextCombineUpright is written as CSS spells it`() {
        let values: [W3C.CSS.TextCombineUpright] = [.none, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "inherit"])
    }

    @Test func `TextEmphasis is written as CSS spells it`() {
        let values: [W3C.CSS.TextEmphasis] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TextEmphasisColor is written as CSS spells it`() {
        let values: [W3C.CSS.TextEmphasisColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TextEmphasisPosition is written as CSS spells it`() {
        let values: [W3C.CSS.TextEmphasisPosition] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TextEmphasisStyle is written as CSS spells it`() {
        let values: [W3C.CSS.TextEmphasisStyle] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TextIndent is written as CSS spells it`() {
        let values: [W3C.CSS.TextIndent] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TextJustify is written as CSS spells it`() {
        let values: [W3C.CSS.TextJustify] = [.none, .auto, .interWord, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "auto", "inter-word", "inherit"])
    }

    @Test func `TextKashidaSpace is written as CSS spells it`() {
        let values: [W3C.CSS.TextKashidaSpace] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TextOrientation is written as CSS spells it`() {
        let values: [W3C.CSS.TextOrientation] = [.mixed, .upright, .sideways, .useGlyphOrientation, .global(.inherit)]
        #expect(values.map(\.description) == ["mixed", "upright", "sideways", "use-glyph-orientation", "inherit"])
    }

    @Test func `TextOverflow is written as CSS spells it`() {
        let values: [W3C.CSS.TextOverflow] = [.clip, .global(.inherit)]
        #expect(values.map(\.description) == ["clip", "inherit"])
    }

    @Test func `TextRendering is written as CSS spells it`() {
        let values: [W3C.CSS.TextRendering] = [.auto, .optimizeSpeed, .optimizeLegibility, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "optimizeSpeed", "optimizeLegibility", "inherit"])
    }

    @Test func `TextShadow is written as CSS spells it`() {
        let values: [W3C.CSS.TextShadow] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TextSizeAdjust is written as CSS spells it`() {
        let values: [W3C.CSS.TextSizeAdjust] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `TextSpacing is written as CSS spells it`() {
        let values: [W3C.CSS.TextSpacing] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TextSpacingTrim is written as CSS spells it`() {
        let values: [W3C.CSS.TextSpacingTrim] = [.normal, .spaceAll, .trimStart, .auto, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "space-all", "trim-start", "auto", "inherit"])
    }

    @Test func `TextTransform is written as CSS spells it`() {
        let values: [W3C.CSS.TextTransform] = [.none, .capitalize, .uppercase, .lowercase, .fullWidth, .mathAuto, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "capitalize", "uppercase", "lowercase", "full-width", "math-auto", "inherit"])
    }

    @Test func `TextUnderlineOffset is written as CSS spells it`() {
        let values: [W3C.CSS.TextUnderlineOffset] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TextUnderlinePosition is written as CSS spells it`() {
        let values: [W3C.CSS.TextUnderlinePosition] = [.fromFont, .global(.inherit)]
        #expect(values.map(\.description) == ["from-font", "inherit"])
    }

    @Test func `TextUnderlinePositionValue is written as CSS spells it`() {
        let values: [W3C.CSS.TextUnderlinePositionValue] = [.auto, .fromFont, .right]
        #expect(values.map(\.description) == ["auto", "from-font", "right"])
    }

    @Test func `TextWrap is written as CSS spells it`() {
        let values: [W3C.CSS.TextWrap] = [.wrap, .nowrap, .pretty, .stable, .global(.inherit)]
        #expect(values.map(\.description) == ["wrap", "nowrap", "pretty", "stable", "inherit"])
    }

    @Test func `TextWrapMode is written as CSS spells it`() {
        let values: [W3C.CSS.TextWrapMode] = [.wrap, .global(.inherit)]
        #expect(values.map(\.description) == ["wrap", "inherit"])
    }

    @Test func `TextWrapStyle is written as CSS spells it`() {
        let values: [W3C.CSS.TextWrapStyle] = [.auto, .balance, .stable, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "balance", "stable", "inherit"])
    }

    @Test func `WhiteSpace is written as CSS spells it`() {
        let values: [W3C.CSS.WhiteSpace] = [.normal, .pre, .preWrap, .preLine, .nowrap, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "pre", "pre-wrap", "pre-line", "nowrap", "inherit"])
    }

    @Test func `WhiteSpaceCollapse is written as CSS spells it`() {
        let values: [W3C.CSS.WhiteSpaceCollapse] = [.collapse, .preserve, .preserveSpaces, .breakSpaces, .global(.inherit)]
        #expect(values.map(\.description) == ["collapse", "preserve", "preserve-spaces", "break-spaces", "inherit"])
    }

    @Test func `WordBreak is written as CSS spells it`() {
        let values: [W3C.CSS.WordBreak] = [.normal, .breakAll, .keepAll, .breakWord, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "break-all", "keep-all", "break-word", "inherit"])
    }

    @Test func `WordSpacing is written as CSS spells it`() {
        let values: [W3C.CSS.WordSpacing] = [.normal, .global(.inherit)]
        #expect(values.map(\.description) == ["normal", "inherit"])
    }
}
