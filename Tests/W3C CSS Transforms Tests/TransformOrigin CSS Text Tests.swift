import Testing
import W3C_CSS
import W3C_CSS_Transforms
import W3C_CSS_Values

@Suite struct `TransformOrigin CSS Text Tests` {
    @Test func `keywords spell their edge`() {
        #expect(W3C.CSS.TransformOrigin.HorizontalKeyword.left.description == "left")
        #expect(W3C.CSS.TransformOrigin.HorizontalKeyword.center.description == "center")
        #expect(W3C.CSS.TransformOrigin.HorizontalKeyword.right.description == "right")
        #expect(W3C.CSS.TransformOrigin.VerticalKeyword.top.description == "top")
        #expect(W3C.CSS.TransformOrigin.VerticalKeyword.center.description == "center")
        #expect(W3C.CSS.TransformOrigin.VerticalKeyword.bottom.description == "bottom")
    }

    @Test func `one, two or three values are separated by spaces`() {
        let distance: W3C.CSS.LengthPercentage = .length(.px(10))
        let left = W3C.CSS.TransformOrigin.horizontal(.left)
        let bottom = W3C.CSS.TransformOrigin.vertical(.bottom)
        #expect(left.description == "left")
        #expect(bottom.description == "bottom")
        #expect(W3C.CSS.TransformOrigin.lengthPercentage(distance).description == "10px")
        #expect(W3C.CSS.TransformOrigin.value(bottom).description == "bottom")
        #expect(W3C.CSS.TransformOrigin.values(left, bottom).description == "left bottom")
        #expect(W3C.CSS.TransformOrigin.values3D(left, bottom, .px(5)).description == "left bottom 5px")
        #expect(W3C.CSS.TransformOrigin.global(.inherit).description == "inherit")
    }
}
