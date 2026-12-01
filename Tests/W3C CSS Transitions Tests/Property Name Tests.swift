import Testing
import W3C_CSS_Shared
import W3C_CSS_Transitions

@Suite struct `Property Name Tests` {
    @Test func `a transition names a property by its type`() {
        #expect(TransitionProperty.property(TransitionDuration.self).description == "transition-duration")
        #expect(TransitionProperty(.init(TransitionDuration.self), .init(W3C.CSSOM.DashedIdent("wash"))).description == "transition-duration, --wash")
    }

    @Test func `a name written as text is an identifier or a custom property`() {
        let names: [Declaration.Name] = ["transform", "--lit"]
        #expect(names.map(\.description) == ["transform", "--lit"])
    }
}
