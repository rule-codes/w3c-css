import Testing
import W3C_CSS
import W3C_CSS_Positioning
import W3C_CSS_Syntax
import W3C_CSS_Values

@Suite struct `Positioning CSS Text Tests` {
    @Test func `anchor-name is a list of dashed identifiers`() {
        let literal: W3C.CSS.AnchorName = "--tip"
        #expect(literal.description == "--tip")
        #expect(W3C.CSS.AnchorName.none.description == "none")
        #expect(W3C.CSS.AnchorName.custom("tip").description == "--tip")
        #expect(W3C.CSS.AnchorName.customs(["tip", "--menu"]).description == "--tip, --menu")
        #expect(W3C.CSS.AnchorName.global(.unset).description == "unset")
    }

    @Test func `position-anchor names one anchor`() {
        let name: Swift.String = "tip"
        #expect(W3C.CSS.PositionAnchor.anchorName(name).description == "--tip")
        #expect(W3C.CSS.PositionAnchor.auto.description == "auto")
        #expect(W3C.CSS.PositionAnchor.global(.inherit).description == "inherit")
    }

    @Test func `clear and float are keywords`() {
        let clear: [W3C.CSS.Clear] = [.none, .left, .right, .both, .inlineStart, .inlineEnd, .global(.initial)]
        #expect(clear.map(\.description) == ["none", "left", "right", "both", "inline-start", "inline-end", "initial"])

        let float: [W3C.CSS.Float] = [.none, .left, .right, .inlineStart, .inlineEnd, .global(.revert)]
        #expect(float.map(\.description) == ["none", "left", "right", "inline-start", "inline-end", "revert"])
    }

    @Test func `position and overlay are keywords`() {
        let position: [W3C.CSS.Position.Property] = [.static, .relative, .absolute, .fixed, .sticky, .global(.revertLayer)]
        #expect(position.map(\.description) == ["static", "relative", "absolute", "fixed", "sticky", "revert-layer"])

        let overlay: [W3C.CSS.Overlay] = [.auto, .none, .global(.inherit)]
        #expect(overlay.map(\.description) == ["auto", "none", "inherit"])
    }

    @Test func `inset drops the sides that repeat`() {
        let one: W3C.CSS.LengthPercentage = 1
        let two: W3C.CSS.LengthPercentage = 2
        let three: W3C.CSS.LengthPercentage = 3
        let four: W3C.CSS.LengthPercentage = 4

        #expect(W3C.CSS.Inset(one).description == "1px")
        #expect(W3C.CSS.Inset(vertical: one, horizontal: two).description == "1px 2px")
        #expect(W3C.CSS.Inset(top: one, horizontal: two, bottom: three).description == "1px 2px 3px")
        #expect(W3C.CSS.Inset(top: one, right: two, bottom: three, left: four).description == "1px 2px 3px 4px")
        #expect(W3C.CSS.Inset.lengthPercentage(two).description == "2px")
        #expect(W3C.CSS.Inset.auto.description == "auto")
        #expect(W3C.CSS.Inset.global(.unset).description == "unset")
    }

    @Test func `an inset side is auto or a length`() {
        let auto: W3C.CSS.Inset.Value = .auto
        let gap = W3C.CSS.Inset.Value.from(5)

        #expect(gap.description == "5px")
        #expect(W3C.CSS.Inset(top: auto, right: gap, bottom: auto, left: gap).description == "auto 5px")
    }

    @Test func `inset takes a number literal as pixels`() {
        let whole: W3C.CSS.Inset = 8
        let fraction: W3C.CSS.Inset = 1.5

        #expect(whole.description == "8px")
        #expect(fraction.description == "1.5px")
    }

    @Test func `inset-block writes its start and end`() {
        let one: W3C.CSS.LengthPercentage = 1
        let two: W3C.CSS.LengthPercentage = 2

        #expect(W3C.CSS.InsetBlock(start: one, end: two).description == "1px 2px")
        #expect(W3C.CSS.InsetBlock.same(one).description == "1px 1px")
        #expect(W3C.CSS.InsetBlock.lengthPercentage(two).description == "2px 2px")
        #expect(W3C.CSS.InsetBlock.auto.description == "auto")
        #expect(W3C.CSS.InsetBlock.global(.initial).description == "initial")
    }

    @Test func `inset-inline writes one value where both sides agree`() {
        let one: W3C.CSS.LengthPercentage = 1
        let two: W3C.CSS.LengthPercentage = 2

        #expect(W3C.CSS.InsetInline(start: one, end: two).description == "1px 2px")
        #expect(W3C.CSS.InsetInline(start: one, end: one).description == "1px")
        #expect(W3C.CSS.InsetInline.sides(start: two, end: nil).description == "2px")
        #expect(W3C.CSS.InsetInline.lengthPercentage(two).description == "2px")
        #expect(W3C.CSS.InsetInline.auto.description == "auto")
        #expect(W3C.CSS.InsetInline.global(.inherit).description == "inherit")
        #expect(W3C.CSS.InsetInline.Value.auto.description == "auto")
        #expect(W3C.CSS.InsetInline.Value.lengthPercentage(one).description == "1px")
    }

    @Test func `the logical inline insets take a number as pixels`() {
        let whole: Int = 6
        let fraction: Double = 2.5

        #expect(W3C.CSS.InsetInlineStart(whole).description == "6px")
        #expect(W3C.CSS.InsetInlineStart(fraction).description == "2.5px")
        #expect(W3C.CSS.InsetInlineEnd(whole).description == "6px")
        #expect(W3C.CSS.InsetInlineEnd(fraction).description == "2.5px")
    }

    @Test func `top and left take a number literal as pixels`() {
        let top: W3C.CSS.Top = 10
        let lower: W3C.CSS.Top = 0.5
        let left: W3C.CSS.Left = 10
        let nearer: W3C.CSS.Left = 0.5

        #expect(top.description == "10px")
        #expect(lower.description == "0.5px")
        #expect(left.description == "10px")
        #expect(nearer.description == "0.5px")
    }

    @Test func `z-index is auto or an integer`() {
        let above: W3C.CSS.ZIndex = 3

        #expect(above.description == "3")
        #expect(W3C.CSS.ZIndex.integer(-1).description == "-1")
        #expect(W3C.CSS.ZIndex.auto.description == "auto")
        #expect(W3C.CSS.ZIndex.global(.unset).description == "unset")
    }

    @Test func `zoom is a factor or a keyword`() {
        let zoom: [W3C.CSS.Zoom] = [.percentage(150), .number(1.5), .normal, .reset, .global(.inherit)]
        #expect(zoom.map(\.description) == ["150%", "1.5", "normal", "reset", "inherit"])
    }

    @Test func `position-try-order names the largest side`() {
        let order: [W3C.CSS.PositionTryOrder] = [
            .normal, .mostHeight, .mostWidth, .mostBlockSize, .mostInlineSize, .global(.initial),
        ]
        #expect(order.map(\.description) == ["normal", "most-height", "most-width", "most-block-size", "most-inline-size", "initial"])
    }

    @Test func `position-visibility joins its conditions with a space`() {
        let visibility: [W3C.CSS.PositionVisibility] = [
            .always, .anchorsVisible, .noOverflow, .combined([.anchorsVisible, .noOverflow]), .global(.unset),
        ]
        #expect(visibility.map(\.description) == ["always", "anchors-visible", "no-overflow", "anchors-visible no-overflow", "unset"])
    }

    @Test func `several tactics are separate fallbacks`() {
        #expect(W3C.CSS.PositionTryFallbacks.tactics([.flipBlock, .flipInline, .flipStart]).description == "flip-block, flip-inline, flip-start")
    }

    @Test func `an inset property takes a built anchor-size()`() {
        let size = W3C.CSS.Anchor.Size("bar", .selfInline)

        #expect(W3C.CSS.Top.anchorSize(size).description == "anchor-size(--bar self-inline)")
    }

    @Test func `an anchor value is an anchor() or a calc()`() {
        let anchor: W3C.CSS.PositionTry.AnchorValue = .anchor("--tip bottom")
        let calculation: W3C.CSS.PositionTry.AnchorValue = .calc("100% + 4px")

        #expect(anchor.description == "anchor(--tip bottom)")
        #expect(anchor.rawValue == "anchor(--tip bottom)")
        #expect(calculation.description == "calc(100% + 4px)")
        #expect(calculation.rawValue == "calc(100% + 4px)")
    }

    @Test func `a position-try rule is named by a dashed identifier`() {
        let rule = W3C.CSS.PositionTry("--below")

        #expect(rule.prelude == "--below")
        #expect(rule.descriptors.isEmpty)
        #expect(W3C.CSS.PositionTry.named("above").prelude == "--above")
    }

    @Test func `a position-try rule writes its descriptors in the order set`() {
        let area: W3C.CSS.PositionArea = .single(.bottom)
        let rule = W3C.CSS.PositionTry.named("below")
            .positionAnchor("--tip")
            .positionArea(area)
            .top(.anchor("bottom"))
            .right(.anchor("right"))
            .bottom(.calc("1px + 2px"))
            .left(.anchor("left"))

        #expect(
            rule.description
                == "@position-try --below { position-anchor: --tip; position-area: bottom; top: anchor(bottom); right: anchor(right); bottom: calc(1px + 2px); left: anchor(left); }"
        )
    }

    @Test func `a position-try rule takes sizes, margin and self alignment`() {
        let width: W3C.CSS.LengthPercentage = 120
        let height: W3C.CSS.LengthPercentage = 40
        let margin: W3C.CSS.LengthPercentage = 4
        let none: W3C.CSS.PositionTry.PositionAreaValue = .none
        let rule = W3C.CSS.PositionTry.named("below")
            .positionArea(none)
            .inset(.anchor("inside"))
            .width(width)
            .height(height)
            .margin(margin)
            .alignSelf(.anchorCenter)
            .justifySelf(.selfStart)

        #expect(
            rule.description
                == "@position-try --below { position-area: none; inset: anchor(inside); width: 120px; height: 40px; margin: 4px; align-self: anchor-center; justify-self: self-start; }"
        )
    }

    @Test func `a position-try margin takes four sides`() {
        let top: W3C.CSS.LengthPercentage = 1
        let right: W3C.CSS.LengthPercentage = 2
        let bottom: W3C.CSS.LengthPercentage = 3
        let left: W3C.CSS.LengthPercentage = 4
        let rule = W3C.CSS.PositionTry.named("below").margin(top, right, bottom, left)

        #expect(rule.description == "@position-try --below { margin: 1px 2px 3px 4px; }")
    }
}
