import Testing
import W3C_CSS
import W3C_CSS_Easing
import W3C_CSS_Syntax
import W3C_CSS_Transitions
import W3C_CSS_Values

@Suite struct `Value Form Tests` {
    @Test func `one value is no list`() {
        #expect(W3C.CSS.TransitionDelay([.s(1)]) == .time(.s(1)))
        #expect(W3C.CSS.TransitionDuration([.s(1)]) == .time(.s(1)))
        #expect(W3C.CSS.TransitionProperty([]) == .none)
        #expect(W3C.CSS.TransitionProperty(["opacity"]) == .custom("opacity"))
    }

    @Test func `a list holds the transitions of its lists`() {
        let one = W3C.CSS.Transition.custom("a", duration: .s(1))
        let two = W3C.CSS.Transition.custom("b", duration: .s(2))
        let nested = W3C.CSS.Transition.list(one, two)
        #expect(W3C.CSS.Transition.list(nested, .global(.inherit), one).description == "a 1s ease,b 2s ease,a 1s ease")
    }

    @Test func `the keywords of the parts`() {
        #expect(W3C.CSS.Transition.global(.inherit).description == "inherit")
        #expect(W3C.CSS.TransitionProperty.none.description == "none")
        #expect(W3C.CSS.TransitionProperty.global(.inherit).description == "inherit")
        #expect(W3C.CSS.TransitionTimingFunction.global(.inherit).description == "inherit")
    }
}
