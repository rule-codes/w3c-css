import Testing
import W3C_CSS
import W3C_CSS_Writing_Modes

extension W3C.CSS.Direction {
    @Suite struct Text {
        @Test func `direction is ltr or rtl`() {
            #expect(W3C.CSS.Direction.ltr.description == "ltr")
            #expect(W3C.CSS.Direction.rtl.description == "rtl")
            #expect(W3C.CSS.Direction.global(.inherit).description == "inherit")
            #expect(W3C.CSS.Direction.rtl.declaration.description == "direction:rtl")
        }
    }
}

extension W3C.CSS.WritingMode {
    @Suite struct Text {
        @Test func `writing modes are written as CSS names them`() {
            #expect(W3C.CSS.WritingMode.horizontalTb.description == "horizontal-tb")
            #expect(W3C.CSS.WritingMode.verticalLr.description == "vertical-lr")
            #expect(W3C.CSS.WritingMode.verticalRl.description == "vertical-rl")
            #expect(W3C.CSS.WritingMode.sidewaysLr.description == "sideways-lr")
            #expect(W3C.CSS.WritingMode.sidewaysRl.description == "sideways-rl")
            #expect(W3C.CSS.WritingMode.global(.unset).description == "unset")
        }
    }
}
