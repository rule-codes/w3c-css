import Testing
import W3C_CSS
import W3C_CSS_Animations
import W3C_CSS_Easing
import W3C_CSS_Syntax
import W3C_CSS_Values

@Suite struct `Value Form Tests` {
    @Test func `an offset writes the parts it has`() {
        #expect(W3C.CSS.Offset.path(path: .path("M0 0"), distance: .px(4), rotate: .auto, anchor: .auto).description == "path(\"M0 0\") 4px auto / auto")
        #expect(W3C.CSS.Offset.position(.auto, .auto).description == "auto / auto")
        #expect(W3C.CSS.Offset.auto.description == "auto")
        #expect(W3C.CSS.Offset.none.description == "none")
    }

    @Test func `a timeline range is a keyframe selector`() throws {
        #expect(W3C.CSS.Keyframes.KeyframeSelector.timelineRange("entry", 25).rawValue == "entry 25%")
    }
}
