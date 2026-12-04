import Testing
import W3C_CSS_Positioning
import W3C_CSS_Shared

@Suite struct `PositionTryFallbacks Tests` {
    @Test func `a position area and a custom option are written as values, not strings`() {
        #expect(W3C.CSS.PositionTryFallbacks.positionArea(.single(.bottom)).description == "bottom")
        #expect(W3C.CSS.PositionTryFallbacks.customOption("--below").description == "--below")
        #expect(W3C.CSS.PositionTryFallbacks.combine(.tactic(.flipBlock), .customOption("--below")).description == "flip-block, --below")
    }
}
