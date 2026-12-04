import Testing
import W3C_CSS_Backgrounds
import W3C_CSS_Shared
import W3C_CSS_Values
import W3C_CSS_Variables

extension W3C.CSS.BoxShadow {
    @Suite struct Lists {
        @Test func `a list of shadows holds a variable`() {
            let ring = W3C.CSS.BoxShadow.shadow(.init(offsetX: .px(0), offsetY: .px(0), blurRadius: .px(0), spreadRadius: .px(2), color: .variable("accent")))
            #expect(W3C.CSS.BoxShadow.list([.variable("pop"), ring]).description == "var(--pop), 0px 0px 0px 2px var(--accent)")
        }
    }
}
