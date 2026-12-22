import Testing
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Color
import W3C_CSS_Values

@Suite struct `Border side color and style Tests` {
    @Test func `border-top-color writes its color`() {
        #expect(W3C.CSS.BorderTopColor.property == "border-top-color")
        #expect([W3C.CSS.BorderTopColor(.named(.red)), .named(.blue)].map(\.description) == ["red", "blue"])
    }

    @Test func `border-right-color writes its color`() {
        #expect(W3C.CSS.BorderRightColor.property == "border-right-color")
        #expect([W3C.CSS.BorderRightColor(.named(.red)), .named(.blue)].map(\.description) == ["red", "blue"])
    }

    @Test func `border-bottom-color writes its color`() {
        #expect(W3C.CSS.BorderBottomColor.property == "border-bottom-color")
        #expect([W3C.CSS.BorderBottomColor(.named(.red)), .named(.blue)].map(\.description) == ["red", "blue"])
    }

    @Test func `border-left-color writes its color`() {
        #expect(W3C.CSS.BorderLeftColor.property == "border-left-color")
        #expect([W3C.CSS.BorderLeftColor(.named(.red)), .named(.blue)].map(\.description) == ["red", "blue"])
    }

    @Test func `border-block-start-color writes its color`() {
        #expect(W3C.CSS.BorderBlockStartColor.property == "border-block-start-color")
        #expect([W3C.CSS.BorderBlockStartColor(.named(.red)), .named(.blue)].map(\.description) == ["red", "blue"])
    }

    @Test func `border-block-end-color writes its color`() {
        #expect(W3C.CSS.BorderBlockEndColor.property == "border-block-end-color")
        #expect([W3C.CSS.BorderBlockEndColor(.named(.red)), .named(.blue)].map(\.description) == ["red", "blue"])
    }

    @Test func `border-inline-start-color writes its color`() {
        #expect(W3C.CSS.BorderInlineStartColor.property == "border-inline-start-color")
        #expect([W3C.CSS.BorderInlineStartColor(.named(.red)), .named(.blue)].map(\.description) == ["red", "blue"])
    }

    @Test func `border-inline-end-color writes its color`() {
        #expect(W3C.CSS.BorderInlineEndColor.property == "border-inline-end-color")
        #expect([W3C.CSS.BorderInlineEndColor(.named(.red)), .named(.blue)].map(\.description) == ["red", "blue"])
    }

    @Test func `border-inline-color writes its color`() {
        #expect(W3C.CSS.BorderInlineColor.property == "border-inline-color")
        #expect([W3C.CSS.BorderInlineColor(.named(.red)), .named(.blue)].map(\.description) == ["red", "blue"])
    }

    @Test func `border-block-color writes its color`() {
        #expect(W3C.CSS.BorderBlockColor.property == "border-block-color")
        #expect([W3C.CSS.BorderBlockColor(.named(.red)), .named(.blue)].map(\.description) == ["red", "blue"])
    }

    @Test func `border-top-style takes the ten line styles and is none at first`() {
        let styles: [W3C.CSS.BorderTopStyle] = [
            .none, .hidden, .solid, .dotted, .dashed, .double, .groove, .ridge, .inset, .outset,
        ]
        #expect(W3C.CSS.BorderTopStyle.property == "border-top-style")
        #expect(styles.map(\.description) == ["none", "hidden", "solid", "dotted", "dashed", "double", "groove", "ridge", "inset", "outset"])
        #expect(W3C.CSS.BorderTopStyle.default.description == "none")
    }

    @Test func `border-right-style takes the ten line styles and is none at first`() {
        let styles: [W3C.CSS.BorderRightStyle] = [
            .none, .hidden, .solid, .dotted, .dashed, .double, .groove, .ridge, .inset, .outset,
        ]
        #expect(W3C.CSS.BorderRightStyle.property == "border-right-style")
        #expect(styles.map(\.description) == ["none", "hidden", "solid", "dotted", "dashed", "double", "groove", "ridge", "inset", "outset"])
        #expect(W3C.CSS.BorderRightStyle.default.description == "none")
    }

    @Test func `border-bottom-style takes the ten line styles and is none at first`() {
        let styles: [W3C.CSS.BorderBottomStyle] = [
            .none, .hidden, .solid, .dotted, .dashed, .double, .groove, .ridge, .inset, .outset,
        ]
        #expect(W3C.CSS.BorderBottomStyle.property == "border-bottom-style")
        #expect(styles.map(\.description) == ["none", "hidden", "solid", "dotted", "dashed", "double", "groove", "ridge", "inset", "outset"])
        #expect(W3C.CSS.BorderBottomStyle.default.description == "none")
    }

    @Test func `border-left-style takes the ten line styles and is none at first`() {
        let styles: [W3C.CSS.BorderLeftStyle] = [
            .none, .hidden, .solid, .dotted, .dashed, .double, .groove, .ridge, .inset, .outset,
        ]
        #expect(W3C.CSS.BorderLeftStyle.property == "border-left-style")
        #expect(styles.map(\.description) == ["none", "hidden", "solid", "dotted", "dashed", "double", "groove", "ridge", "inset", "outset"])
        #expect(W3C.CSS.BorderLeftStyle.default.description == "none")
    }

    @Test func `border-block-start-style takes the ten line styles and is none at first`() {
        let styles: [W3C.CSS.BorderBlockStartStyle] = [
            .none, .hidden, .solid, .dotted, .dashed, .double, .groove, .ridge, .inset, .outset,
        ]
        #expect(W3C.CSS.BorderBlockStartStyle.property == "border-block-start-style")
        #expect(styles.map(\.description) == ["none", "hidden", "solid", "dotted", "dashed", "double", "groove", "ridge", "inset", "outset"])
        #expect(W3C.CSS.BorderBlockStartStyle.default.description == "none")
    }

    @Test func `border-block-end-style takes the ten line styles and is none at first`() {
        let styles: [W3C.CSS.BorderBlockEndStyle] = [
            .none, .hidden, .solid, .dotted, .dashed, .double, .groove, .ridge, .inset, .outset,
        ]
        #expect(W3C.CSS.BorderBlockEndStyle.property == "border-block-end-style")
        #expect(styles.map(\.description) == ["none", "hidden", "solid", "dotted", "dashed", "double", "groove", "ridge", "inset", "outset"])
        #expect(W3C.CSS.BorderBlockEndStyle.default.description == "none")
    }

    @Test func `border-inline-start-style takes the ten line styles and is none at first`() {
        let styles: [W3C.CSS.BorderInlineStartStyle] = [
            .none, .hidden, .solid, .dotted, .dashed, .double, .groove, .ridge, .inset, .outset,
        ]
        #expect(W3C.CSS.BorderInlineStartStyle.property == "border-inline-start-style")
        #expect(styles.map(\.description) == ["none", "hidden", "solid", "dotted", "dashed", "double", "groove", "ridge", "inset", "outset"])
        #expect(W3C.CSS.BorderInlineStartStyle.default.description == "none")
    }

    @Test func `border-inline-end-style takes the ten line styles and is none at first`() {
        let styles: [W3C.CSS.BorderInlineEndStyle] = [
            .none, .hidden, .solid, .dotted, .dashed, .double, .groove, .ridge, .inset, .outset,
        ]
        #expect(W3C.CSS.BorderInlineEndStyle.property == "border-inline-end-style")
        #expect(styles.map(\.description) == ["none", "hidden", "solid", "dotted", "dashed", "double", "groove", "ridge", "inset", "outset"])
        #expect(W3C.CSS.BorderInlineEndStyle.default.description == "none")
    }

    @Test func `border-inline-style takes the ten line styles and is none at first`() {
        let styles: [W3C.CSS.BorderInlineStyle] = [
            .none, .hidden, .solid, .dotted, .dashed, .double, .groove, .ridge, .inset, .outset,
        ]
        #expect(W3C.CSS.BorderInlineStyle.property == "border-inline-style")
        #expect(styles.map(\.description) == ["none", "hidden", "solid", "dotted", "dashed", "double", "groove", "ridge", "inset", "outset"])
        #expect(W3C.CSS.BorderInlineStyle.default.description == "none")
    }
}
