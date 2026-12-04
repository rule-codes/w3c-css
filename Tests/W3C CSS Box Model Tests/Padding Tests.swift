import Testing
import W3C_CSS_Box_Model
import W3C_CSS_Shared
import W3C_CSS_Values

@Suite struct `Padding Tests` {
    @Test func `a side not given is written as zero, never as declarations`() {
        let padding = W3C.CSS.Padding.sides(top: .px(4), right: nil, bottom: .px(4), left: nil)
        #expect(padding.description == "4px 0px")
        #expect(!padding.description.contains(":"))
    }
}
