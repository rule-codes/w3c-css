import Testing
import W3C
import W3C_CSS
import W3C_CSS_Display

@Suite struct `Value Form Tests` {
    @Test func `an outer and an inner display are both written`() {
        #expect(W3C.CSS.Display.multiKeyword(outer: .block, inner: .flex).description == "block flex")
        #expect(W3C.CSS.Display.listItem(outer: .inline, inner: .flowRoot).description == "inline flow-root list-item")
        #expect(W3C.CSS.Display.listItem().description == "list-item")
    }
}
