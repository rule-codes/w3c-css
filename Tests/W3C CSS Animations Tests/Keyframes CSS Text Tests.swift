import Testing
import W3C_CSS
import W3C_CSS_Animations
import W3C_CSS_Syntax

@Suite struct `Keyframes CSS Text Tests` {
    @Test func `the prelude is the name`() {
        #expect(W3C.CSS.Keyframes("fade").prelude == "fade")
    }

    @Test func `a repeated selector replaces the property it has and adds the one it lacks`() {
        let frames = W3C.CSS.Keyframes("fade")
            .keyframe(.from, ["opacity": "0"])
            .keyframe(.from, ["opacity": "0.5", "scale": "1"])
        #expect(frames.description == "@keyframes fade {\n  from { opacity: 0.5; scale: 1; }\n}")
    }
}
