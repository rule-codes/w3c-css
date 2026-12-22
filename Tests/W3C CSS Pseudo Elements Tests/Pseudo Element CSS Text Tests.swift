import Testing
import W3C_CSS
import W3C_CSS_Pseudo_Elements
import W3C_CSS_Selectors

@Suite struct `Pseudo Element CSS Text Tests` {
    @Test func `functional pseudo elements are named without their argument`() {
        #expect(W3C.CSS.Part.name == "part")
        #expect(W3C.CSS.Slotted.name == "slotted")
    }

    @Test func `an erased pseudo element keeps its text`() {
        let elements: [W3C.CSS.AnyPseudoElement] = [
            .before, .after, .firstLine, .firstLetter, .selection, .placeholder, .marker, .backdrop, .fileSelectorButton,
        ]
        #expect(
            elements.map(\.description) == [
                "::before", "::after", "::first-line", "::first-letter", "::selection", "::placeholder", "::marker",
                "::backdrop", "::file-selector-button",
            ]
        )
    }

    @Test func `view transition pseudo elements take a transition name`() {
        #expect(W3C.CSS.Selector.Pseudo.Element.viewTransitionGroup("card").description == "::view-transition-group(card)")
        #expect(W3C.CSS.Selector.Pseudo.Element.viewTransitionOld("card").description == "::view-transition-old(card)")
        #expect(W3C.CSS.Selector.Pseudo.Element.viewTransitionNew("card").description == "::view-transition-new(card)")
    }

    @Test func `a pseudo element alone or after a selector`() {
        #expect(W3C.CSS.Selector.pseudo(W3C.CSS.Selector.Pseudo.Element.marker).description == "::marker")
        #expect(W3C.CSS.Selector.class("note").before.description == ".note::before")
        #expect(W3C.CSS.Selector.class("note").after.description == ".note::after")
    }
}
