import Testing
import W3C_CSS_Animations
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `Offset Tests` {
    @Test func `both percentages are the position, with no anchor`() {
        #expect(W3C.CSS.Offset.percentage(.init(25), .init(75)).description == "25% 75%")
    }
}
