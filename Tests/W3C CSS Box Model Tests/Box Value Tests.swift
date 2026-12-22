import Testing
import W3C_CSS
import W3C_CSS_Box_Model
import W3C_CSS_Values

extension W3C.CSS {
    enum `Box Value Tests` {}
}

extension W3C.CSS.`Box Value Tests` {
    @Suite struct Margins {
        @Test func `margin takes one to four values`() {
            #expect((4 as W3C.CSS.Margin).description == "4px")
            #expect((1.5 as W3C.CSS.Margin).description == "1.5px")
            #expect(W3C.CSS.Margin.auto.description == "auto")
            #expect(W3C.CSS.Margin.lengthPercentage(.px(2)).description == "2px")
            #expect(W3C.CSS.Margin.sides(vertical: W3C.CSS.LengthPercentage.px(1), horizontal: .px(2)).description == "1px 2px")
            #expect(W3C.CSS.Margin.sides(vertical: .px(1)).description == "1px 0px")
            #expect(W3C.CSS.Margin.sides(horizontal: .px(2)).description == "0px 2px")
            #expect(W3C.CSS.Margin.sides(top: 1, right: 2, bottom: 3, left: 4).description == "1px 2px 3px 4px")
            #expect(W3C.CSS.Margin.sides(top: 1).description == "1px 0px 0px 0px")
            #expect(W3C.CSS.Margin.sides(left: 1).description == "0px 0px 0px 1px")
            #expect(W3C.CSS.Margin.topHorizontalBottom(1, .px(2), 3).description == "1px 2px 3px")
        }

        @Test func `each margin longhand writes a length or auto`() {
            #expect((1 as W3C.CSS.MarginTop).description == "1px")
            #expect((1.5 as W3C.CSS.MarginTop).description == "1.5px")
            #expect((1 as W3C.CSS.MarginRight).description == "1px")
            #expect((1.5 as W3C.CSS.MarginRight).description == "1.5px")
            #expect((1 as W3C.CSS.MarginBottom).description == "1px")
            #expect((1.5 as W3C.CSS.MarginBottom).description == "1.5px")
            #expect((1 as W3C.CSS.MarginLeft).description == "1px")
            #expect((1.5 as W3C.CSS.MarginLeft).description == "1.5px")
            #expect((1 as W3C.CSS.MarginBlockStart).description == "1px")
            #expect((1.5 as W3C.CSS.MarginBlockStart).description == "1.5px")
            #expect((1 as W3C.CSS.MarginBlockEnd).description == "1px")
            #expect((1.5 as W3C.CSS.MarginBlockEnd).description == "1.5px")
            #expect((1 as W3C.CSS.MarginInlineStart).description == "1px")
            #expect((1.5 as W3C.CSS.MarginInlineStart).description == "1.5px")
            #expect((1 as W3C.CSS.MarginInlineEnd).description == "1px")
            #expect((1.5 as W3C.CSS.MarginInlineEnd).description == "1.5px")
            #expect(W3C.CSS.MarginBottom.auto.description == "auto")
        }

        @Test func `logical margins take a start and an end`() {
            #expect(W3C.CSS.MarginBlock(W3C.CSS.LengthPercentage.px(1), .px(2)).description == "1px 2px")
            #expect(W3C.CSS.MarginBlock(W3C.CSS.LengthPercentage.px(1)).description == "1px")
            #expect(W3C.CSS.MarginBlock(W3C.CSS.Length.px(1), .px(2)).description == "1px 2px")
            #expect(W3C.CSS.MarginBlock(W3C.CSS.Length.px(1)).description == "1px")
            #expect(W3C.CSS.MarginBlock.lengthPercentage(.px(3)).description == "3px")
            #expect(W3C.CSS.MarginInline.auto.description == "auto")
            #expect(W3C.CSS.MarginInline.percentage(5, 10).description == "5% 10%")
            #expect(W3C.CSS.MarginInline.length(.px(2)).description == "2px")
            #expect(W3C.CSS.MarginInline.percentage(5).description == "5%")
        }

        @Test func `margin trim names the edges`() {
            #expect(W3C.CSS.MarginTrim.none.description == "none")
            #expect(W3C.CSS.MarginTrim.blockStart.description == "block-start")
            #expect(W3C.CSS.MarginTrim.all.description == "block-start block-end inline-start inline-end")
            #expect(W3C.CSS.MarginTrim.trim(.blockStart, .inlineEnd).description == "block-start inline-end")
        }
    }

    @Suite struct Paddings {
        @Test func `padding takes one to four values`() {
            #expect((4 as W3C.CSS.Padding).description == "4px")
            #expect((1.5 as W3C.CSS.Padding).description == "1.5px")
            #expect(W3C.CSS.Padding.lengthPercentage(.px(2)).description == "2px")
            #expect(W3C.CSS.Padding.verticalHorizontal(.px(1), .px(2)).description == "1px 2px")
            #expect(W3C.CSS.Padding.topHorizontalBottom(.px(1), .px(2), .px(3)).description == "1px 2px 3px")
            #expect(W3C.CSS.Padding.sides(.px(1), .px(2), .px(3), .px(4)).description == "1px 2px 3px 4px")
        }

        @Test func `padding named by side collapses to the shortest form`() {
            #expect(W3C.CSS.Padding.sides(vertical: W3C.CSS.LengthPercentage.px(1), horizontal: .px(2)).description == "1px 2px")
            #expect(W3C.CSS.Padding.sides(vertical: .px(1)).description == "1px 0px")
            #expect(W3C.CSS.Padding.sides(horizontal: .px(2)).description == "0px 2px")
            #expect(W3C.CSS.Padding.sides(top: .px(1), right: .px(1), bottom: .px(1), left: .px(1)).description == "1px")
            #expect(W3C.CSS.Padding.sides(top: .px(1), right: .px(2), left: .px(2)).description == "1px 2px 0px")
            #expect(W3C.CSS.Padding.sides(top: .px(1)).description == "1px 0px 0px")
        }

        @Test func `logical padding shorthands`() {
            #expect(W3C.CSS.PaddingBlock.px(1).description == "1px")
            #expect(W3C.CSS.PaddingBlock.px(1, 2).description == "1px 2px")
            #expect(W3C.CSS.PaddingBlock.em(1).description == "1em")
            #expect(W3C.CSS.PaddingBlock.em(1, 2).description == "1em 2em")
            #expect(W3C.CSS.PaddingBlock.percentage(5).description == "5%")
            #expect(W3C.CSS.PaddingBlock.percentage(5, 10).description == "5% 10%")
            #expect(W3C.CSS.PaddingBlock.separate(start: .px(1), end: .px(2)).description == "1px 2px")
            #expect((3 as W3C.CSS.PaddingBlock).description == "3px")
            #expect((1.5 as W3C.CSS.PaddingBlock).description == "1.5px")

            #expect(W3C.CSS.PaddingInline.px(1).description == "1px")
            #expect(W3C.CSS.PaddingInline.px(1, 2).description == "1px 2px")
            #expect(W3C.CSS.PaddingInline.em(1).description == "1em")
            #expect(W3C.CSS.PaddingInline.em(1, 2).description == "1em 2em")
            #expect(W3C.CSS.PaddingInline.percentage(5).description == "5%")
            #expect(W3C.CSS.PaddingInline.percentage(5, 10).description == "5% 10%")
            #expect(W3C.CSS.PaddingInline.separate(start: .px(1), end: .px(2)).description == "1px 2px")
            #expect((3 as W3C.CSS.PaddingInline).description == "3px")
            #expect((1.5 as W3C.CSS.PaddingInline).description == "1.5px")
        }

        @Test func `each padding longhand writes a length`() {
            #expect((1 as W3C.CSS.PaddingTop).description == "1px")
            #expect((1.5 as W3C.CSS.PaddingTop).description == "1.5px")
            #expect((1 as W3C.CSS.PaddingRight).description == "1px")
            #expect((1.5 as W3C.CSS.PaddingRight).description == "1.5px")
            #expect((1.5 as W3C.CSS.PaddingBottom).description == "1.5px")
            #expect((1 as W3C.CSS.PaddingLeft).description == "1px")
            #expect((1.5 as W3C.CSS.PaddingLeft).description == "1.5px")
            #expect((1 as W3C.CSS.PaddingBlockStart).description == "1px")
            #expect((1.5 as W3C.CSS.PaddingBlockStart).description == "1.5px")
            #expect((1 as W3C.CSS.PaddingBlockEnd).description == "1px")
            #expect((1.5 as W3C.CSS.PaddingBlockEnd).description == "1.5px")
            #expect((1 as W3C.CSS.PaddingInlineStart).description == "1px")
            #expect((1.5 as W3C.CSS.PaddingInlineStart).description == "1.5px")
            #expect((1 as W3C.CSS.PaddingInlineEnd).description == "1px")
            #expect((1.5 as W3C.CSS.PaddingInlineEnd).description == "1.5px")
        }
    }

    @Suite struct Sizes {
        @Test func `box sizes accept numbers as pixels`() {
            #expect((10 as W3C.CSS.MaxHeight).description == "10px")
            #expect((1.5 as W3C.CSS.MaxHeight).description == "1.5px")
            #expect((10 as W3C.CSS.MaxWidth).description == "10px")
            #expect((1.5 as W3C.CSS.MaxWidth).description == "1.5px")
            #expect((10 as W3C.CSS.MinHeight).description == "10px")
            #expect((1.5 as W3C.CSS.MinHeight).description == "1.5px")
            #expect((10 as W3C.CSS.MinWidth).description == "10px")
            #expect((1.5 as W3C.CSS.MinWidth).description == "1.5px")
            #expect(W3C.CSS.Height.stretch.description == "stretch")
            #expect(W3C.CSS.Height.fitContentLength(.px(5)).description == "fit-content(5px)")
        }
    }

    @Suite struct Overflows {
        @Test func `overflow takes one keyword or two`() {
            #expect(W3C.CSS.Overflow(.hidden).description == "hidden")
            #expect(W3C.CSS.Overflow(.hidden, .scroll).description == "hidden scroll")
            #expect(W3C.CSS.OverflowX.clip.description == "clip")
            #expect(W3C.CSS.OverflowY.scroll.description == "scroll")
            #expect(W3C.CSS.OverflowBlock.visible.description == "visible")
            #expect(W3C.CSS.OverflowInline.hidden.description == "hidden")
            #expect(W3C.CSS.OverflowAnchor.none.description == "none")
            #expect(W3C.CSS.OverflowWrap.breakWord.description == "break-word")
        }

        @Test func `the clip margin is a box, a length or both`() {
            #expect(W3C.CSS.OverflowClipMargin.px(2).description == "2px")
            #expect(W3C.CSS.OverflowClipMargin.em(2).description == "2em")
            #expect(W3C.CSS.OverflowClipMargin.rem(2).description == "2rem")
            #expect((3 as W3C.CSS.OverflowClipMargin).description == "3px")
            #expect((1.5 as W3C.CSS.OverflowClipMargin).description == "1.5px")
            #expect(W3C.CSS.OverflowClipMargin.visualBox(.contentBox).description == "content-box")
            #expect(W3C.CSS.OverflowClipMargin.boxWithLength(.paddingBox, .px(1)).description == "padding-box 1px")
        }
    }
}
