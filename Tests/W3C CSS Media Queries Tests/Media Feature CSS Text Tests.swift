import Testing
import W3C_CSS
import W3C_CSS_Media_Queries
import W3C_CSS_Syntax
import W3C_CSS_Values

@Suite struct `Media Feature CSS Text Tests` {
    @Test func `discrete and range features`() {
        #expect(W3C.CSS.Media.prefersReducedData(.reduce).prelude == "(prefers-reduced-data: reduce)")
        #expect(W3C.CSS.Media.hover(W3C.CSS.Media.HoverCapability.none).prelude == "(hover: none)")
        #expect(W3C.CSS.Media.anyHover(.hover).prelude == "(any-hover: hover)")
        #expect(W3C.CSS.Media.pointer(.coarse).prelude == "(pointer: coarse)")
        #expect(W3C.CSS.Media.anyPointer(.fine).prelude == "(any-pointer: fine)")
        #expect(W3C.CSS.Media.displayMode(.minimalUi).prelude == "(display-mode: minimal-ui)")
        #expect(W3C.CSS.Media.maxResolution(.dppx(2)).prelude == "(max-resolution: 2dppx)")
        #expect(W3C.CSS.Media.scripting(.initialOnly).prelude == "(scripting: initial-only)")
        #expect(W3C.CSS.Media.update(.slow).prelude == "(update: slow)")
    }

    @Test func `an import is limited to one or several media`() {
        let sheet = W3C.CSS.Import(url: "a.css")
        #expect(sheet.media(W3C.CSS.Media.print).description == #"@import url("a.css") print;"#)
        #expect(sheet.media([W3C.CSS.Media.screen, W3C.CSS.Media.print]).description == #"@import url("a.css") screen, print;"#)
    }

    @Test func `two media types keep the modifier of either`() {
        let onlyScreen = W3C.CSS.Media([.type(.screen, .only)])
        #expect(W3C.CSS.Media.screen.and(onlyScreen).prelude == "only screen")
    }

    @Test func `the negation of the empty list, which matches all, is not all`() {
        #expect(W3C.CSS.Media([]).not().prelude == "not all")
    }
}
