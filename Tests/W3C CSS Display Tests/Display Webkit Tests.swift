import Testing
import W3C
import W3C_CSS_Shared

@testable import W3C_CSS_Display

extension W3C.CSS.Display {
    @Suite
    struct Vendor {
        @Test
        func `the legacy flexible box`() {
            #expect(W3C.CSS.Display.webkitBox.description == "-webkit-box")
        }
    }
}
