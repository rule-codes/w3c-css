import Testing
import W3C_CSS_Positioning
import W3C_CSS_Shared

@Suite struct `PositionTryFallbacks Tests` {
    @Test func `a position area and a custom option are written as values, not strings`() {
        #expect(PositionTryFallbacks.positionArea(.single(.bottom)).description == "bottom")
        #expect(PositionTryFallbacks.customOption("--below").description == "--below")
        #expect(PositionTryFallbacks.combine(.tactic(.flipBlock), .customOption("--below")).description == "flip-block, --below")
    }
}
