import Testing
import W3C
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Color
import W3C_CSS_Images
import W3C_CSS_Values
import W3C_CSS_Variables

@Suite struct `Value Form Tests` {
    @Test func `a border without a part is none`() {
        #expect(W3C.CSS.Border.properties().description == "none")
        #expect(W3C.CSS.BorderBlockEnd.properties().description == "none")
        #expect(W3C.CSS.BorderBlockStart.properties().description == "none")
    }

    @Test func `a calculated size is a width`() {
        let size: W3C.CSS.LengthPercentage = .calculation(.sum(.length(1, .px), .length(2, .em)))
        #expect(W3C.CSS.BackgroundSize.lengthPercentage(size).description == "calc(1px + 2em)")
    }

    @Test func `a border image is a url or a gradient`() {
        #expect(W3C.CSS.BorderImageSource.gradient(.linear(direction: nil, colorStops: [.init(.named(.red)), .init(.named(.blue))])).description == "linear-gradient(red, blue)")
        #expect(W3C.CSS.BorderImage.Configuration(source: .url("a.png"), slice: .init(.number(1))).description == "url(\"a.png\") 1")
    }

    @Test func `one shadow is no list`() {
        let shadow = W3C.CSS.BoxShadow.Shadow(offsetX: .px(1), offsetY: .px(2), color: .named(.red), isInset: true)
        #expect(W3C.CSS.BoxShadow([shadow]) == .shadow(shadow))
        #expect(W3C.CSS.BoxShadow([shadow]).description == "inset 1px 2px red")
    }
}
