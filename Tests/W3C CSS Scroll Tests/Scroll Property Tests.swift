import Testing
import W3C_CSS
import W3C_CSS_Color
import W3C_CSS_Scroll
import W3C_CSS_Values

enum `Scroll Property Tests` {}

extension `Scroll Property Tests` {
    @Suite
    struct Test {

        @Test
        func `overscroll and scroll behaviour are written as their keywords`() {
            let written = [
                (W3C.CSS.OverscrollBehavior.single(.auto)).description,
                (W3C.CSS.OverscrollBehavior.horizontalVertical(.contain, .none)).description,
                (W3C.CSS.OverscrollBehavior.global(.inherit)).description,
                (W3C.CSS.OverscrollBehaviorBlock.auto).description,
                (W3C.CSS.OverscrollBehaviorBlock.contain).description,
                (W3C.CSS.OverscrollBehaviorBlock.none).description,
                (W3C.CSS.OverscrollBehaviorBlock.global(.inherit)).description,
                (W3C.CSS.OverscrollBehaviorInline.auto).description,
                (W3C.CSS.OverscrollBehaviorInline.contain).description,
                (W3C.CSS.OverscrollBehaviorInline.none).description,
                (W3C.CSS.OverscrollBehaviorInline.global(.inherit)).description,
                (W3C.CSS.OverscrollBehaviorX.auto).description,
                (W3C.CSS.OverscrollBehaviorX.contain).description,
                (W3C.CSS.OverscrollBehaviorX.none).description,
                (W3C.CSS.OverscrollBehaviorX.global(.inherit)).description,
                (W3C.CSS.OverscrollBehaviorY.auto).description,
                (W3C.CSS.OverscrollBehaviorY.contain).description,
                (W3C.CSS.OverscrollBehaviorY.none).description,
                (W3C.CSS.OverscrollBehaviorY.global(.inherit)).description,
                (W3C.CSS.ScrollBehavior.auto).description,
                (W3C.CSS.ScrollBehavior.smooth).description,
                (W3C.CSS.ScrollBehavior.global(.inherit)).description,
            ]
            let expected = [
                "auto",
                "contain none",
                "inherit",
                "auto",
                "contain",
                "none",
                "inherit",
                "auto",
                "contain",
                "none",
                "inherit",
                "auto",
                "contain",
                "none",
                "inherit",
                "auto",
                "contain",
                "none",
                "inherit",
                "auto",
                "smooth",
                "inherit",
            ]

            #expect(written == expected)
        }

        @Test
        func `a scroll margin writes its sides in CSS order`() {
            let written = [
                (W3C.CSS.ScrollMargin(integerLiteral: 1)).description,
                (W3C.CSS.ScrollMargin(floatLiteral: 1.5)).description,
                (W3C.CSS.ScrollMargin.length(.em(2))).description,
                (W3C.CSS.ScrollMargin.verticalHorizontal(1, 2)).description,
                (W3C.CSS.ScrollMargin.topHorizontalBottom(1, 2, 3)).description,
                (W3C.CSS.ScrollMargin.topRightBottomLeft(1, 2, 3, 4)).description,
                (W3C.CSS.ScrollMargin.global(.inherit)).description,
                (W3C.CSS.ScrollMarginBlock(integerLiteral: 1)).description,
                (W3C.CSS.ScrollMarginBlock(floatLiteral: 1.5)).description,
                (W3C.CSS.ScrollMarginBlock.length(.em(2))).description,
                (W3C.CSS.ScrollMarginBlock.startEnd(1, 2)).description,
                (W3C.CSS.ScrollMarginBlock.global(.inherit)).description,
                (W3C.CSS.ScrollMarginInline(integerLiteral: 1)).description,
                (W3C.CSS.ScrollMarginInline(floatLiteral: 1.5)).description,
                (W3C.CSS.ScrollMarginInline.length(.em(2))).description,
                (W3C.CSS.ScrollMarginInline.startEnd(1, 2)).description,
                (W3C.CSS.ScrollMarginInline.global(.inherit)).description,
                (W3C.CSS.ScrollMarginBlockEnd(integerLiteral: 1)).description,
                (W3C.CSS.ScrollMarginBlockEnd(floatLiteral: 1.5)).description,
                (W3C.CSS.ScrollMarginBlockEnd.global(.inherit)).description,
                (W3C.CSS.ScrollMarginBlockStart(integerLiteral: 1)).description,
                (W3C.CSS.ScrollMarginBlockStart(floatLiteral: 1.5)).description,
                (W3C.CSS.ScrollMarginBlockStart.global(.inherit)).description,
                (W3C.CSS.ScrollMarginBottom(integerLiteral: 1)).description,
                (W3C.CSS.ScrollMarginBottom(floatLiteral: 1.5)).description,
                (W3C.CSS.ScrollMarginBottom.global(.inherit)).description,
                (W3C.CSS.ScrollMarginInlineEnd(integerLiteral: 1)).description,
                (W3C.CSS.ScrollMarginInlineEnd(floatLiteral: 1.5)).description,
                (W3C.CSS.ScrollMarginInlineEnd.global(.inherit)).description,
                (W3C.CSS.ScrollMarginInlineStart(integerLiteral: 1)).description,
                (W3C.CSS.ScrollMarginInlineStart(floatLiteral: 1.5)).description,
                (W3C.CSS.ScrollMarginInlineStart.global(.inherit)).description,
                (W3C.CSS.ScrollMarginLeft(integerLiteral: 1)).description,
                (W3C.CSS.ScrollMarginLeft(floatLiteral: 1.5)).description,
                (W3C.CSS.ScrollMarginLeft.global(.inherit)).description,
                (W3C.CSS.ScrollMarginRight(integerLiteral: 1)).description,
                (W3C.CSS.ScrollMarginRight(floatLiteral: 1.5)).description,
                (W3C.CSS.ScrollMarginRight.global(.inherit)).description,
                (W3C.CSS.ScrollMarginTop(integerLiteral: 1)).description,
                (W3C.CSS.ScrollMarginTop(floatLiteral: 1.5)).description,
                (W3C.CSS.ScrollMarginTop.global(.inherit)).description,
            ]
            let expected = [
                "1px",
                "1.5px",
                "2em",
                "1px 2px",
                "1px 2px 3px",
                "1px 2px 3px 4px",
                "inherit",
                "1px",
                "1.5px",
                "2em",
                "1px 2px",
                "inherit",
                "1px",
                "1.5px",
                "2em",
                "1px 2px",
                "inherit",
                "1px",
                "1.5px",
                "inherit",
                "1px",
                "1.5px",
                "inherit",
                "1px",
                "1.5px",
                "inherit",
                "1px",
                "1.5px",
                "inherit",
                "1px",
                "1.5px",
                "inherit",
                "1px",
                "1.5px",
                "inherit",
                "1px",
                "1.5px",
                "inherit",
                "1px",
                "1.5px",
                "inherit",
            ]

            #expect(written == expected)
        }

        @Test
        func `a scroll padding writes auto, its sides or a global keyword`() {
            let written = [
                (W3C.CSS.ScrollPadding.auto).description,
                (W3C.CSS.ScrollPadding.lengthPercentage(.length(.px(1)))).description,
                (W3C.CSS.ScrollPadding.percent(vertical: 1, horizontal: 2)).description,
                (W3C.CSS.ScrollPadding.percent(top: 1, horizontal: 2, bottom: 3)).description,
                (W3C.CSS.ScrollPadding.percent(top: 1, right: 2, bottom: 3, left: 4)).description,
                (W3C.CSS.ScrollPadding.global(.inherit)).description,
                (W3C.CSS.ScrollPaddingBlock.auto).description,
                (W3C.CSS.ScrollPaddingBlock.px(1)).description,
                (W3C.CSS.ScrollPaddingBlock.lengthPercentage(.length(.px(2)))).description,
                (W3C.CSS.ScrollPaddingBlock.startEnd(.length(.px(1)), .length(.px(2)))).description,
                (W3C.CSS.ScrollPaddingBlock.global(.inherit)).description,
                (W3C.CSS.ScrollPaddingInline.auto).description,
                (W3C.CSS.ScrollPaddingInline.all(.length(.px(1)))).description,
                (W3C.CSS.ScrollPaddingInline.startEnd(start: .length(.px(1)), end: .length(.px(2)))).description,
                (W3C.CSS.ScrollPaddingInline.global(.inherit)).description,
                (W3C.CSS.ScrollPaddingBlockEnd.auto).description,
                (W3C.CSS.ScrollPaddingBlockEnd.lengthPercentage(.length(.px(1)))).description,
                (W3C.CSS.ScrollPaddingBlockEnd.global(.inherit)).description,
                (W3C.CSS.ScrollPaddingBlockStart.auto).description,
                (W3C.CSS.ScrollPaddingBlockStart.lengthPercentage(.length(.px(1)))).description,
                (W3C.CSS.ScrollPaddingBlockStart.global(.inherit)).description,
                (W3C.CSS.ScrollPaddingBlockStart.px(2)).description,
                (W3C.CSS.ScrollPaddingBlockStart.percent(3)).description,
                (W3C.CSS.ScrollPaddingBottom.auto).description,
                (W3C.CSS.ScrollPaddingBottom.lengthPercentage(.length(.px(1)))).description,
                (W3C.CSS.ScrollPaddingBottom.global(.inherit)).description,
                (W3C.CSS.ScrollPaddingBottom.px(2)).description,
                (W3C.CSS.ScrollPaddingBottom.percent(3)).description,
                (W3C.CSS.ScrollPaddingInlineEnd.auto).description,
                (W3C.CSS.ScrollPaddingInlineEnd.lengthPercentage(.length(.px(1)))).description,
                (W3C.CSS.ScrollPaddingInlineEnd.global(.inherit)).description,
                (W3C.CSS.ScrollPaddingInlineStart.auto).description,
                (W3C.CSS.ScrollPaddingInlineStart.lengthPercentage(.length(.px(1)))).description,
                (W3C.CSS.ScrollPaddingInlineStart.global(.inherit)).description,
                (W3C.CSS.ScrollPaddingLeft.auto).description,
                (W3C.CSS.ScrollPaddingLeft.lengthPercentage(.length(.px(1)))).description,
                (W3C.CSS.ScrollPaddingLeft.global(.inherit)).description,
                (W3C.CSS.ScrollPaddingRight.auto).description,
                (W3C.CSS.ScrollPaddingRight.lengthPercentage(.length(.px(1)))).description,
                (W3C.CSS.ScrollPaddingRight.global(.inherit)).description,
                (W3C.CSS.ScrollPaddingRight.px(2)).description,
                (W3C.CSS.ScrollPaddingRight.percent(3)).description,
                (W3C.CSS.ScrollPaddingTop.auto).description,
                (W3C.CSS.ScrollPaddingTop.lengthPercentage(.length(.px(1)))).description,
                (W3C.CSS.ScrollPaddingTop.global(.inherit)).description,
                (W3C.CSS.ScrollPaddingTop.px(2)).description,
                (W3C.CSS.ScrollPaddingTop.percent(3)).description,
            ]
            let expected = [
                "auto",
                "1px",
                "1% 2%",
                "1% 2% 3%",
                "1% 2% 3% 4%",
                "inherit",
                "auto",
                "1px",
                "2px",
                "1px 2px",
                "inherit",
                "auto",
                "1px",
                "1px 2px",
                "inherit",
                "auto",
                "1px",
                "inherit",
                "auto",
                "1px",
                "inherit",
                "2px",
                "3%",
                "auto",
                "1px",
                "inherit",
                "2px",
                "3%",
                "auto",
                "1px",
                "inherit",
                "auto",
                "1px",
                "inherit",
                "auto",
                "1px",
                "inherit",
                "auto",
                "1px",
                "inherit",
                "2px",
                "3%",
                "auto",
                "1px",
                "inherit",
                "2px",
                "3%",
            ]

            #expect(written == expected)
        }

        @Test
        func `scroll snapping is written as its alignment, stop and axis`() {
            let written = [
                (W3C.CSS.ScrollSnapAlign.none).description,
                (W3C.CSS.ScrollSnapAlign.start).description,
                (W3C.CSS.ScrollSnapAlign.end).description,
                (W3C.CSS.ScrollSnapAlign.center).description,
                (W3C.CSS.ScrollSnapAlign.blockInline(block: .start, inline: .end)).description,
                (W3C.CSS.ScrollSnapAlign.global(.inherit)).description,
                (W3C.CSS.ScrollSnapStop.normal).description,
                (W3C.CSS.ScrollSnapStop.always).description,
                (W3C.CSS.ScrollSnapStop.global(.inherit)).description,
                (W3C.CSS.ScrollSnapType.none).description,
                (W3C.CSS.ScrollSnapType.axis(.block)).description,
                (W3C.CSS.ScrollSnapType.axis(.inline, strictness: .proximity)).description,
                (W3C.CSS.ScrollSnapType.xMandatory).description,
                (W3C.CSS.ScrollSnapType.global(.inherit)).description,
            ]
            let expected = [
                "none",
                "start",
                "end",
                "center",
                "start end",
                "inherit",
                "normal",
                "always",
                "inherit",
                "none",
                "block",
                "inline proximity",
                "x mandatory",
                "inherit",
            ]

            #expect(written == expected)
        }

        @Test
        func `a scroll timeline's name is a dashed identifier`() {
            let written = [
                (W3C.CSS.ScrollTimeline.none).description,
                (W3C.CSS.ScrollTimeline.named("a")).description,
                (W3C.CSS.ScrollTimeline.named("--a", axis: .x)).description,
                (W3C.CSS.ScrollTimeline.global(.inherit)).description,
                (W3C.CSS.ScrollTimeline.CustomIdent(rawValue: "b")).description,
                (W3C.CSS.ScrollTimelineAxis.block).description,
                (W3C.CSS.ScrollTimelineAxis.global(.inherit)).description,
                (W3C.CSS.ScrollTimelineName.none).description,
                (W3C.CSS.ScrollTimelineName.named("a")).description,
                (W3C.CSS.ScrollTimelineName.global(.inherit)).description,
            ]
            let expected = [
                "none",
                "--a",
                "--a x",
                "inherit",
                "--b",
                "block",
                "inherit",
                "none",
                "--a",
                "inherit",
            ]

            #expect(written == expected)
        }

        @Test
        func `a scrollbar is written as its colours, gutter and width`() {
            let written = [
                (W3C.CSS.ScrollbarColor.auto).description,
                (W3C.CSS.ScrollbarColor.named(thumb: .red, track: .blue)).description,
                (W3C.CSS.ScrollbarColor.hex(thumb: "ff0000", track: "0000ff")).description,
                (W3C.CSS.ScrollbarColor.rgb(thumbR: 1, thumbG: 2, thumbB: 3, trackR: 4, trackG: 5, trackB: 6)).description,
                (W3C.CSS.ScrollbarColor.global(.inherit)).description,
                (W3C.CSS.ScrollbarGutter.auto).description,
                (W3C.CSS.ScrollbarGutter.stable).description,
                (W3C.CSS.ScrollbarGutter.stableBothEdges).description,
                (W3C.CSS.ScrollbarGutter.global(.inherit)).description,
                (W3C.CSS.ScrollbarWidth.auto).description,
                (W3C.CSS.ScrollbarWidth.thin).description,
                (W3C.CSS.ScrollbarWidth.none).description,
                (W3C.CSS.ScrollbarWidth.global(.inherit)).description,
            ]
            let expected = [
                "auto",
                "red blue",
                "#ff0000 #0000ff",
                "rgb(1, 2, 3) rgb(4, 5, 6)",
                "inherit",
                "auto",
                "stable",
                "stable both-edges",
                "inherit",
                "auto",
                "thin",
                "none",
                "inherit",
            ]

            #expect(written == expected)
        }
    }
}
