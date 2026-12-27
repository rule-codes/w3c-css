import Testing
import W3C
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Color
import W3C_CSS_Images
import W3C_CSS_Syntax
import W3C_CSS_UI
import W3C_CSS_Values

@Suite struct `Value Text Tests` {
    @Test func `AccentColor is written as CSS spells it`() {
        let values: [W3C.CSS.AccentColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `CaptionSide is written as CSS spells it`() {
        let values: [W3C.CSS.CaptionSide] = [.top, .global(.inherit)]
        #expect(values.map(\.description) == ["top", "inherit"])
    }

    @Test func `CaretColor is written as CSS spells it`() {
        let values: [W3C.CSS.CaretColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `EmptyCells is written as CSS spells it`() {
        let values: [W3C.CSS.EmptyCells] = [.show, .global(.inherit)]
        #expect(values.map(\.description) == ["show", "inherit"])
    }

    @Test func `FieldSizing is written as CSS spells it`() {
        let values: [W3C.CSS.FieldSizing] = [.fixed, .global(.inherit)]
        #expect(values.map(\.description) == ["fixed", "inherit"])
    }

    @Test func `ForcedColorAdjust is written as CSS spells it`() {
        let values: [W3C.CSS.ForcedColorAdjust] = [.auto, .none, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "none", "inherit"])
    }

    @Test func `ImeMode is written as CSS spells it`() {
        let values: [W3C.CSS.ImeMode] = [.auto, .normal, .active, .inactive, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "normal", "active", "inactive", "inherit"])
    }

    @Test func `InterpolateSize is written as CSS spells it`() {
        let values: [W3C.CSS.InterpolateSize] = [.numericOnly, .global(.inherit)]
        #expect(values.map(\.description) == ["numeric-only", "inherit"])
    }

    @Test func `MozFloatEdge is written as CSS spells it`() {
        let values: [W3C.CSS.MozFloatEdge] = [.contentBox, .global(.inherit)]
        #expect(values.map(\.description) == ["content-box", "inherit"])
    }

    @Test func `MozForceBrokenImageIcon is written as CSS spells it`() {
        let values: [W3C.CSS.MozForceBrokenImageIcon] = [.off, .global(.inherit)]
        #expect(values.map(\.description) == ["0", "inherit"])
    }

    @Test func `MozImageRegion is written as CSS spells it`() {
        let values: [W3C.CSS.MozImageRegion] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `MozOrient is written as CSS spells it`() {
        let values: [W3C.CSS.MozOrient] = [.inline, .block, .horizontal, .global(.inherit)]
        #expect(values.map(\.description) == ["inline", "block", "horizontal", "inherit"])
    }

    @Test func `MozUserFocus is written as CSS spells it`() {
        let values: [W3C.CSS.MozUserFocus] = [.none, .normal, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "normal", "inherit"])
    }

    @Test func `MozUserInput is written as CSS spells it`() {
        let values: [W3C.CSS.MozUserInput] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `Outline is written as CSS spells it`() {
        let values: [W3C.CSS.Outline] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `OutlineColor is written as CSS spells it`() {
        let values: [W3C.CSS.OutlineColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `OutlineOffset is written as CSS spells it`() {
        let values: [W3C.CSS.OutlineOffset] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `OutlineStyle is written as CSS spells it`() {
        let values: [W3C.CSS.OutlineStyle] = [.auto, .none, .ridge, .inset, .outset, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "none", "ridge", "inset", "outset", "inherit"])
    }

    @Test func `OutlineWidth is written as CSS spells it`() {
        let values: [W3C.CSS.OutlineWidth] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `PointerEvents is written as CSS spells it`() {
        let values: [W3C.CSS.PointerEvents] = [.auto, .none, .visibleFill, .visibleStroke, .visible, .painted, .fill, .stroke, .all, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "none", "visibleFill", "visibleStroke", "visible", "painted", "fill", "stroke", "all", "inherit"])
    }

    @Test func `PrintColorAdjust is written as CSS spells it`() {
        let values: [W3C.CSS.PrintColorAdjust] = [.exact, .global(.inherit)]
        #expect(values.map(\.description) == ["exact", "inherit"])
    }

    @Test func `Resize is written as CSS spells it`() {
        let values: [W3C.CSS.Resize] = [.none, .both, .horizontal, .vertical, .block, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "both", "horizontal", "vertical", "block", "inherit"])
    }

    @Test func `SpeakAs is written as CSS spells it`() {
        let values: [W3C.CSS.SpeakAs] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `SpeakAs.SpeakingMode is written as CSS spells it`() {
        let values: [W3C.CSS.SpeakAs.SpeakingMode] = [.normal]
        #expect(values.map(\.description) == ["normal"])
    }

    @Test func `TableLayout is written as CSS spells it`() {
        let values: [W3C.CSS.TableLayout] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `TouchAction is written as CSS spells it`() {
        let values: [W3C.CSS.TouchAction] = [.auto, .none, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "none", "inherit"])
    }

    @Test func `UserModify is written as CSS spells it`() {
        let values: [W3C.CSS.UserModify] = [.readOnly, .readWrite, .writeOnly, .global(.inherit)]
        #expect(values.map(\.description) == ["read-only", "read-write", "write-only", "inherit"])
    }

    @Test func `UserSelect is written as CSS spells it`() {
        let values: [W3C.CSS.UserSelect] = [.none, .auto, .text, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "auto", "text", "inherit"])
    }

    @Test func `WebkitBorderBefore is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitBorderBefore] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `WebkitBoxReflect is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitBoxReflect] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `WebkitMaskBoxImage is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitMaskBoxImage] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `WebkitMaskComposite is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitMaskComposite] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `WebkitMaskPositionX is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitMaskPositionX] = [.lengthPercentage(.px(4)), .global(.inherit)]
        #expect(values.map(\.description) == ["4px", "inherit"])
    }

    @Test func `WebkitMaskPositionY is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitMaskPositionY] = [.lengthPercentage(.px(4)), .global(.inherit)]
        #expect(values.map(\.description) == ["4px", "inherit"])
    }

    @Test func `WebkitMaskRepeatX is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitMaskRepeatX] = [.round, .global(.inherit)]
        #expect(values.map(\.description) == ["round", "inherit"])
    }

    @Test func `WebkitMaskRepeatY is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitMaskRepeatY] = [.space, .global(.inherit)]
        #expect(values.map(\.description) == ["space", "inherit"])
    }

    @Test func `WebkitTapHighlightColor is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitTapHighlightColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `WebkitTextFillColor is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitTextFillColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `WebkitTextSecurity is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitTextSecurity] = [.none, .disc, .circle, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "disc", "circle", "inherit"])
    }

    @Test func `WebkitTextStroke is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitTextStroke] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `WebkitTextStroke.StrokeWidth is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitTextStroke.StrokeWidth] = [.medium]
        #expect(values.map(\.description) == ["medium"])
    }

    @Test func `WebkitTextStrokeColor is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitTextStrokeColor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `WebkitTextStrokeWidth is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitTextStrokeWidth] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `WebkitTouchCallout is written as CSS spells it`() {
        let values: [W3C.CSS.WebkitTouchCallout] = [.none, .global(.inherit)]
        #expect(values.map(\.description) == ["none", "inherit"])
    }
}
