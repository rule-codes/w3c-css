import Testing
import W3C_CSS_Shared
import W3C_CSS_Transitions

extension W3C.CSS.TransitionProperty {
    @Suite struct Naming {
        @Test func `a transition names a property by its type`() {
            #expect(W3C.CSS.TransitionProperty.property(W3C.CSS.TransitionDuration.self).description == "transition-duration")
            #expect(W3C.CSS.TransitionProperty(.init(W3C.CSS.TransitionDuration.self), .init(W3C.CSSOM.DashedIdent("wash"))).description == "transition-duration, --wash")
        }

        @Test func `a name written as text is an identifier or a custom property`() {
            let names: [W3C.CSS.Declaration.Name] = ["transform", "--lit"]
            #expect(names.map(\.description) == ["transform", "--lit"])
        }
    }
}
