import Testing
import W3C
import W3C_CSS
import W3C_CSS_Box_Model
import W3C_CSS_Values

@Suite struct `Value Form Tests` {
    @Test func `fit-content without a limit is a keyword`() {
        #expect(W3C.CSS.MaxHeight.fitContent().description == "fit-content")
        #expect(W3C.CSS.MaxWidth.fitContent().description == "fit-content")
        #expect(W3C.CSS.MinHeight.fitContent().description == "fit-content")
        #expect(W3C.CSS.MinWidth.fitContent().description == "fit-content")
    }

    @Test func `fit-content with a limit is a function`() {
        #expect(W3C.CSS.Width.fitContentLength(.px(4)).description == "fit-content(4px)")
    }

    @Test func `four different sides are all written`() {
        #expect(W3C.CSS.Padding.sides(.px(1), .px(2), .px(3), .px(4)).description == "1px 2px 3px 4px")
    }

    @Test func `named sides are shortened where they are equal`() {
        #expect(W3C.CSS.Padding.named(.init(top: .px(1), right: .px(2), bottom: .px(3), left: .px(4))).description == "1px 2px 3px 4px")
        #expect(W3C.CSS.Padding.named(.init(top: .px(1), right: .px(2), bottom: .px(3), left: .px(2))).description == "1px 2px 3px")
        #expect(W3C.CSS.Padding.named(.init(top: .px(1), right: .px(2), bottom: .px(1), left: .px(2))).description == "1px 2px")
        #expect(W3C.CSS.Padding.named(.init(top: .px(1), right: .px(1), bottom: .px(1), left: .px(1))).description == "1px")
    }
}
