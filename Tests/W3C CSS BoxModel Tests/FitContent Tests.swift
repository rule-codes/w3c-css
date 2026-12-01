import Testing
import W3C_CSS_BoxModel
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `FitContent Tests` {
    @Test func `the minimum and maximum sizes close fit-content`() {
        #expect(MaxWidth.fitContent(.px(10)).description == "fit-content(10px)")
        #expect(MaxHeight.fitContent(.px(10)).description == "fit-content(10px)")
        #expect(MinWidth.fitContent(.px(10)).description == "fit-content(10px)")
        #expect(MinHeight.fitContent(.px(10)).description == "fit-content(10px)")
    }
}
