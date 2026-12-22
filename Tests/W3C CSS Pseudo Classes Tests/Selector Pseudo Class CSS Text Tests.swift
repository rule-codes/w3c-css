import Testing
import W3C_CSS
import W3C_CSS_Pseudo_Classes
import W3C_CSS_Selectors

@Suite struct `Selector Pseudo Class CSS Text Tests` {
    @Test func `a pseudo class follows the selector`() {
        let button = W3C.CSS.Selector.class("button")
        let selectors: [W3C.CSS.Selector] = [
            button.hover, button.active, button.focus, button.focusVisible, button.focusWithin,
        ]
        #expect(
            selectors.map(\.description) == [
                ".button:hover", ".button:active", ".button:focus", ".button:focus-visible", ".button:focus-within",
            ]
        )
        #expect(button.firstChild.description == ".button:first-child")
        #expect(button.lastChild.description == ".button:last-child")
        #expect(button.checked.description == ".button:checked")
        #expect(button.disabled.description == ".button:disabled")
        #expect(button.popoverOpen.description == ".button:popover-open")
    }
}
