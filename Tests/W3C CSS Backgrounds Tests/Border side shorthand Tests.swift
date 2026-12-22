import Testing
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Color
import W3C_CSS_Values

@Suite struct `Border side shorthand Tests` {
    @Test func `border-top writes the width, the style and the color it was given`() {
        let values: [W3C.CSS.BorderTop] = [
            .none,
            .hidden,
            .solid,
            .dotted,
            .dashed,
            .double,
            .groove,
            .ridge,
            .inset,
            .outset,
            .init(.thin, .solid),
            .init(.solid, .named(.red)),
            .init(.thick, .dashed, .named(.red)),
            .init(width: .medium, color: .named(.red)),
            .thin(.solid),
            .medium(.solid),
            .thick(.solid),
        ]
        #expect(W3C.CSS.BorderTop.property == "border-top")
        #expect(
            values.map(\.description) == [
                "none", "hidden", "solid", "dotted", "dashed", "double", "groove", "ridge", "inset", "outset", "thin solid", "solid red", "thick dashed red", "medium red", "thin solid",
                "medium solid", "thick solid",
            ]
        )
    }

    @Test func `border-right writes the width, the style and the color it was given`() {
        let values: [W3C.CSS.BorderRight] = [
            .none,
            .hidden,
            .solid,
            .dotted,
            .dashed,
            .double,
            .groove,
            .ridge,
            .inset,
            .outset,
            .init(.thin, .solid),
            .init(.solid, .named(.red)),
            .init(.thick, .dashed, .named(.red)),
            .init(width: .medium, color: .named(.red)),
        ]
        #expect(W3C.CSS.BorderRight.property == "border-right")
        #expect(
            values.map(\.description) == ["none", "hidden", "solid", "dotted", "dashed", "double", "groove", "ridge", "inset", "outset", "thin solid", "solid red", "thick dashed red", "medium red"]
        )
    }

    @Test func `border-bottom writes the width, the style and the color it was given`() {
        let values: [W3C.CSS.BorderBottom] = [
            .none,
            .hidden,
            .solid,
            .dotted,
            .dashed,
            .double,
            .groove,
            .ridge,
            .inset,
            .outset,
            .init(.thin, .solid),
            .init(.solid, .named(.red)),
            .init(.thick, .dashed, .named(.red)),
            .init(width: .medium, color: .named(.red)),
            .lineStyle(.groove),
        ]
        #expect(W3C.CSS.BorderBottom.property == "border-bottom")
        #expect(
            values.map(\.description) == [
                "none", "hidden", "solid", "dotted", "dashed", "double", "groove", "ridge", "inset", "outset", "thin solid", "solid red", "thick dashed red", "medium red", "groove",
            ]
        )
    }

    @Test func `border-left writes the width, the style and the color it was given`() {
        let values: [W3C.CSS.BorderLeft] = [
            .style(.ridge),
            .all(.thin, .solid, .named(.red)),
            .init(.thick, .dashed, .named(.red)),
            .init(width: .medium, color: .named(.red)),
            .none,
            .solid,
            .outset,
        ]
        #expect(W3C.CSS.BorderLeft.property == "border-left")
        #expect(values.map(\.description) == ["ridge", "thin solid red", "thick dashed red", "medium red", "none", "solid", "outset"])
    }

    @Test func `border-inline writes the width, the style and the color it was given`() {
        let values: [W3C.CSS.BorderInline] = [
            .style(.ridge),
            .all(.thin, .solid, .named(.red)),
            .init(.thick, .dashed, .named(.red)),
            .init(width: .medium, color: .named(.red)),
            .thin(.solid),
            .medium(.solid),
            .thick(.solid),
        ]
        #expect(W3C.CSS.BorderInline.property == "border-inline")
        #expect(values.map(\.description) == ["ridge", "thin solid red", "thick dashed red", "medium red", "thin solid", "medium solid", "thick solid"])
    }

    @Test func `border-inline-start writes the width, the style and the color it was given`() {
        let values: [W3C.CSS.BorderInlineStart] = [
            .style(.ridge),
            .all(.thin, .solid, .named(.red)),
            .init(.thick, .dashed, .named(.red)),
            .init(width: .medium, color: .named(.red)),
        ]
        #expect(W3C.CSS.BorderInlineStart.property == "border-inline-start")
        #expect(values.map(\.description) == ["ridge", "thin solid red", "thick dashed red", "medium red"])
    }

    @Test func `border-inline-end writes the width, the style and the color it was given`() {
        let values: [W3C.CSS.BorderInlineEnd] = [
            .style(.ridge),
            .all(.thin, .solid, .named(.red)),
            .init(.thick, .dashed, .named(.red)),
            .init(width: .medium, color: .named(.red)),
            .none,
            .solid,
            .outset,
        ]
        #expect(W3C.CSS.BorderInlineEnd.property == "border-inline-end")
        #expect(values.map(\.description) == ["ridge", "thin solid red", "thick dashed red", "medium red", "none", "solid", "outset"])
    }

    @Test func `border-block writes the width, the style and the color it was given`() {
        let values: [W3C.CSS.BorderBlock] = [
            .lineStyle(.solid),
            .styleAndColor(.solid, .named(.red)),
            .width(.thin),
            .all(.thick, .dashed, .named(.red)),
            .thin(.solid),
            .medium(.solid),
            .thick(.solid),
        ]
        #expect(W3C.CSS.BorderBlock.property == "border-block")
        #expect(values.map(\.description) == ["solid", "solid red", "thin", "thick dashed red", "thin solid", "medium solid", "thick solid"])
    }

    @Test func `border-block-start writes the width, the style and the color it was given`() {
        let values: [W3C.CSS.BorderBlockStart] = [
            .lineStyle(.solid),
            .properties(width: .thin, style: .dotted, color: .named(.red)),
            .thin(.solid),
            .medium(.solid),
            .thick(.solid),
        ]
        #expect(W3C.CSS.BorderBlockStart.property == "border-block-start")
        #expect(values.map(\.description) == ["solid", "thin dotted red", "thin solid", "medium solid", "thick solid"])
    }

    @Test func `border-block-end writes the width, the style and the color it was given`() {
        let values: [W3C.CSS.BorderBlockEnd] = [
            .lineStyle(.solid),
            .properties(width: .thin, style: .dotted, color: .named(.red)),
            .thin(.solid),
            .medium(.solid),
            .thick(.solid),
        ]
        #expect(W3C.CSS.BorderBlockEnd.property == "border-block-end")
        #expect(values.map(\.description) == ["solid", "thin dotted red", "thin solid", "medium solid", "thick solid"])
    }
}
