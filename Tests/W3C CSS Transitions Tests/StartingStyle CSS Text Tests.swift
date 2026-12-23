import Testing
import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Transitions
import W3C_CSS_Values

@Suite struct `StartingStyle CSS Text Tests` {
    @Test func `an empty rule, standalone or nested`() {
        #expect(W3C.CSS.StartingStyle().prelude.isEmpty)
        #expect(W3C.CSS.StartingStyle().description == "@starting-style { }")
        #expect(W3C.CSS.StartingStyle.standalone().description == "@starting-style { }")
        #expect(W3C.CSS.StartingStyle.nested().description == "@starting-style { }")
    }

    @Test func `declarations are written in the order given`() {
        let style = W3C.CSS.StartingStyle()
            .opacity(0.5)
            .backgroundColor(.named(.red))
            .declaration("width", "0px")
        #expect(style.description == "@starting-style { opacity: 0.5; background-color: red; width: 0px; }")
    }

    @Test func `each transform replaces the one before it`() {
        let style = W3C.CSS.StartingStyle()
        #expect(style.transform("rotate(45deg)").description == "@starting-style { transform: rotate(45deg); }")
        #expect(style.scale(1.5, 2).description == "@starting-style { transform: scale(1.5, 2); }")
        #expect(style.scaleX(0.5).description == "@starting-style { transform: scaleX(0.5); }")
        #expect(style.scaleY(0).description == "@starting-style { transform: scaleY(0); }")
        #expect(style.scaleX(0.5).scaleY(2).description == "@starting-style { transform: scaleY(2); }")
    }

    @Test func `the view transition rule`() {
        #expect(W3C.CSS.ViewTransition().prelude.isEmpty)
        #expect(W3C.CSS.ViewTransition().description == "@view-transition { }")
        #expect(W3C.CSS.ViewTransition().navigation(.auto).description == "@view-transition { navigation: auto; }")
    }
}
