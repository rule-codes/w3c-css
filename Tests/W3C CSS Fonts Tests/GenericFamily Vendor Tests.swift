import Testing
import W3C
import W3C_CSS_Shared

@testable import W3C_CSS_Fonts

extension W3C.CSS.FontFamily {
    @Suite
    struct Vendor {
        @Test
        func `the WebKit system font keeps its name unquoted`() {
            let family = W3C.CSS.FontFamily.families([.generic(.appleSystem), .specific("Example Sans"), .generic(.sansSerif)])
            #expect(family.description == "-apple-system, \"Example Sans\", sans-serif")
        }
    }
}
