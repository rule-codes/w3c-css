import Testing
import W3C_CSS_Shared
import W3C_CSS_Syntax

@testable import W3C_CSS_Animations

extension W3C.CSS.Keyframes {
    @Suite
    struct Rules {
        @Test
        func `a named animation with two keyframes`() {
            let rule = W3C.CSS.Rule.keyframes(
                "fade",
                [
                    .keyframe([.from], [.init(name: "opacity", value: "0")]),
                    .keyframe([.percentage(50), .to], [.init(name: "opacity", value: "1")]),
                ]
            )
            #expect(rule.description == "@keyframes fade {\n  from { opacity: 0; }\n  50%, to { opacity: 1; }\n}")
        }
    }
}

extension W3C.CSS.Keyframes {
    @Suite struct Building {
        @Test func `each keyframe added keeps the ones before it, in order`() {
            let frames = W3C.CSS.Keyframes("pulse").keyframe(.from, ["opacity": "0", "scale": "0.9"]).keyframe(.to, ["opacity": "1"])
            #expect(frames.description == "@keyframes pulse {\n  from { opacity: 0; scale: 0.9; }\n  to { opacity: 1; }\n}")
        }
    }
}
