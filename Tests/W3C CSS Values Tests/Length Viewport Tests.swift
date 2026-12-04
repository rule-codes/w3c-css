import Testing
import W3C
import W3C_CSS_Shared

@testable import W3C_CSS_Values

extension W3C.CSS.Length.Unit {
    @Suite
    struct Viewport {
        @Test(arguments: [
            (W3C.CSS.Length.Unit.dvh, "100dvh"), (.dvw, "100dvw"), (.svh, "100svh"), (.svw, "100svw"), (.lvh, "100lvh"), (.lvw, "100lvw"),
        ])
        func `dynamic, small and large viewport units`(unit: W3C.CSS.Length.Unit, expected: String) {
            #expect(W3C.CSS.Length.length(100, unit).description == expected)
        }
    }
}
