import Testing
import W3C
import W3C_CSS
import W3C_CSS_Positioning
import W3C_CSS_Syntax
import W3C_CSS_Values

@Suite struct `Value Form Tests` {
    @Test func `a physical area names its rows and columns`() {
        #expect(W3C.CSS.PositionArea.vertical(.spanBottom, .spanRight).description == "span-bottom span-right")
        #expect(W3C.CSS.PositionArea.vertical(.spanAll, .spanRight).description == "span-all span-right")
    }

    @Test func `a fallback is a tactic or an area`() {
        #expect(W3C.CSS.PositionTryFallbacks.tactic(.flipBlock).description == "flip-block")
        #expect(W3C.CSS.PositionTryFallbacks.combined([.positionArea(.single(.top)), .tactic(.flipBlock)]).description == "top, flip-block")
    }
}
