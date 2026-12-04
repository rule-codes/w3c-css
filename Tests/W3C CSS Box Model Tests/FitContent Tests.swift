import Testing
import W3C_CSS_Box_Model
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `FitContent Tests` {
    @Test func `the minimum and maximum sizes close fit-content`() {
        #expect(W3C.CSS.MaxWidth.fitContent(.px(10)).description == "fit-content(10px)")
        #expect(W3C.CSS.MaxHeight.fitContent(.px(10)).description == "fit-content(10px)")
        #expect(W3C.CSS.MinWidth.fitContent(.px(10)).description == "fit-content(10px)")
        #expect(W3C.CSS.MinHeight.fitContent(.px(10)).description == "fit-content(10px)")
    }
}
