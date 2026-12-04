import Testing
public import W3C
public import W3C_CSS_Shared

@testable import W3C_CSS_Display

@Suite
struct `Display Webkit Tests` {
    @Test
    func `the legacy flexible box`() {
        #expect(W3C.CSS.Display.webkitBox.description == "-webkit-box")
    }
}
