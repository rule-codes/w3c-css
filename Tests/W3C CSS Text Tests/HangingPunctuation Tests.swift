import Testing
public import W3C
public import W3C_CSS_Shared
import W3C_CSS_Text

@Suite struct `HangingPunctuation Tests` {
    @Test func `options keep the order written`() {
        #expect(W3C.CSS.HangingPunctuation.options([.first, .allowEnd, .last]).description == "first allow-end last")
    }
}
