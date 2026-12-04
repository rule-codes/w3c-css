import Testing
import W3C_CSS_Selectors
import W3C_CSS_Shared

@testable import W3C_CSS_Pseudo_Elements

extension W3C.CSS.Selector.Pseudo {
    @Suite
    struct Vendor {
        @Test
        func `WebKit's scrollbar, details marker and search cancel button`() {
            #expect(W3C.CSS.Selector.Pseudo.Element.webkitScrollbar.description == "::-webkit-scrollbar")
            #expect(W3C.CSS.Selector.Pseudo.Element.webkitDetailsMarker.description == "::-webkit-details-marker")
            #expect(W3C.CSS.Selector.Pseudo.Element.webkitSearchCancelButton.description == "::-webkit-search-cancel-button")
        }
    }
}
