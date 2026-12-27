import Testing
import W3C
import W3C_CSS
import W3C_CSS_Images
import W3C_CSS_Masking
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Value Form Tests` {
    @Test func `layers are separated by commas`() {
        #expect(W3C.CSS.Mask.layers([.init(.url("a.svg"), clip: .noClip), .init(.url("b.svg"), clip: .viewBox)]).description == "url(\"a.svg\") no-clip, url(\"b.svg\") view-box")
    }

    @Test func `a calculated size is a width`() {
        let size: W3C.CSS.LengthPercentage = .calculation(.sum(.length(1, .px), .length(2, .em)))
        #expect(W3C.CSS.MaskSize.lengthPercentage(size).description == "calc(1px + 2em)")
    }
}
