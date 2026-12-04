import Testing
import W3C_CSS_Shared
import W3C_CSS_Transitions

@Suite struct `TransitionProperty Tests` {
    @Test func `a property name is an identifier, not a string`() {
        #expect(W3C.CSS.TransitionProperty.custom("opacity").description == "opacity")
        #expect(W3C.CSS.TransitionProperty("opacity", "--glow").description == "opacity, --glow")
    }
}
