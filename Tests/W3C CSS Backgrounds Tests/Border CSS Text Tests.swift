import Testing
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Color
import W3C_CSS_Values

@Suite struct `Border CSS Text Tests` {
    @Test func `the border shorthand writes width, style and colour`() {
        let border = W3C.CSS.Border(width: .thin, style: .solid, color: .named(.red))
        #expect(border.description == "thin solid red")
        #expect(W3C.CSS.Border.thin(.dashed).description == "thin dashed")
        #expect(W3C.CSS.Border.medium(.solid).description == "medium solid")
        #expect(W3C.CSS.Border.thick(.double).description == "thick double")
    }

    @Test func `the side shorthands write width, style and colour`() {
        let start = W3C.CSS.BorderBlockStart(width: .thick, style: .double, color: .named(.blue))
        #expect(start.declaration.description == "border-block-start:thick double blue")

        #expect(W3C.CSS.BorderBottom.thin(.solid).description == "thin solid")
        #expect(W3C.CSS.BorderBottom.medium(.dotted).description == "medium dotted")
        #expect(W3C.CSS.BorderBottom.thick(.ridge).description == "thick ridge")

        #expect(W3C.CSS.BorderRight.thin(.solid).description == "thin solid")
        #expect(W3C.CSS.BorderRight.medium(.groove).description == "medium groove")
        #expect(W3C.CSS.BorderRight.thick(.inset).description == "thick inset")

        let inline = W3C.CSS.BorderInlineStart(W3C.CSS.LineStyle.dashed)
        #expect(inline.declaration.description == "border-inline-start:dashed")
    }

    @Test func `the logical block style and width take one value or start and end`() {
        #expect(W3C.CSS.BorderBlockStyle(W3C.CSS.LineStyle.solid).description == "solid")
        #expect(W3C.CSS.BorderBlockStyle(start: .solid, end: .dashed).description == "solid dashed")
        #expect(W3C.CSS.BorderBlockWidth(start: .thin, end: .thick).description == "thin thick")
    }

    @Test func `a corner radius from a percentage`() {
        #expect(W3C.CSS.BorderTopRightRadius.percentage(50).declaration.description == "border-top-right-radius:50%")
    }

    @Test func `three and four border widths are written in side order`() {
        let three = W3C.CSS.BorderWidth.Values(top: .thin, horizontal: .medium, bottom: .thick)
        #expect(three.description == "thin medium thick")
        let four = W3C.CSS.BorderWidth.Values(.thick, .medium, .thin, .medium)
        #expect(four.description == "thick medium thin medium")

        let width = W3C.CSS.BorderWidth(top: .thin, horizontal: .medium, bottom: .thick)
        #expect(width.declaration.description == "border-width:thin medium thick")
        let sides = W3C.CSS.BorderWidth(.thin, .medium, .thick, .thin)
        #expect(sides.declaration.description == "border-width:thin medium thick thin")
    }

    @Test func `shadows are a comma separated list`() {
        let near = W3C.CSS.BoxShadow.Shadow(offsetX: .px(1), offsetY: .px(2))
        let far = W3C.CSS.BoxShadow.Shadow(offsetX: .px(3), offsetY: .px(4))
        #expect(W3C.CSS.BoxShadow(near).description == "1px 2px")
        #expect(W3C.CSS.BoxShadow([near, far]).description == "1px 2px, 3px 4px")
        #expect(W3C.CSS.BoxShadow(far, near).description == "3px 4px, 1px 2px")
        #expect(W3C.CSS.BoxShadow([W3C.CSS.BoxShadow.Shadow]()).description == "none")
    }
}
