import Testing
import W3C_CSS
import W3C_CSS_Containment
import W3C_CSS_Values

@Suite struct `Containment CSS Text Tests` {
    @Test func `logical size conditions`() {
        #expect(W3C.CSS.Container.Condition.inlineSize(.greaterThan(.px(300))).description == "(inline-size > 300px)")
        #expect(W3C.CSS.Container.Condition.blockSize(.lessThanOrEqual(.px(200))).description == "(block-size <= 200px)")
    }

    @Test func `container queries by feature`() {
        #expect(W3C.CSS.Container.height(.greaterThanOrEqual(.px(100))).description == "(height >= 100px)")
        #expect(W3C.CSS.Container.inlineSize(name: "side", .lessThan(.px(300))).description == "side (inline-size < 300px)")
        #expect(W3C.CSS.Container.blockSize(.equalTo(.px(50))).description == "(block-size = 50px)")
        #expect(W3C.CSS.Container.aspectRatio(.greaterThanOrEqual(16, 9)).description == "(aspect-ratio >= 16 / 9)")
        #expect(W3C.CSS.Container.orientation(.portrait).description == "(orientation: portrait)")
        #expect(W3C.CSS.Container.scrollState(.stuck(.top)).description == "scroll-state(stuck: top)")
        #expect(W3C.CSS.Container.style(.init(name: "--theme", value: "dark")).description == "style(--theme: dark)")
    }

    @Test func `the operators join conditions and keep the left name`() {
        let wide = W3C.CSS.Container.width(name: "card", .greaterThan(.px(400)))
        let tall = W3C.CSS.Container.height(.greaterThan(.px(100)))
        #expect((wide && tall).description == "card (width > 400px) and (height > 100px)")
        #expect((wide || tall).description == "card (width > 400px) or (height > 100px)")
    }

    @Test func `scroll states`() {
        let states: [W3C.CSS.Container.ScrollState] = [.scrollable(.blockEnd), .stuck(.inlineStart), .snapped(.x)]
        #expect(states.map(\.description) == ["scrollable: block-end", "stuck: inline-start", "snapped: x"])
        #expect(states.map(\.rawValue) == ["scrollable: block-end", "stuck: inline-start", "snapped: x"])
    }

    @Test func `contain keywords and their combinations`() {
        let single: [W3C.CSS.Contain] = [.none, .strict, .content, .size, .inlineSize, .layout, .style, .paint]
        #expect(single.map(\.description) == ["none", "strict", "content", "size", "inline-size", "layout", "style", "paint"])
        let values: [W3C.CSS.ContainValue] = [.size, .inlineSize, .layout, .style, .paint]
        #expect(values.map(\.description) == ["size", "inline-size", "layout", "style", "paint"])
        #expect(W3C.CSS.Contain.sizeLayout.description == "size layout")
        #expect(W3C.CSS.Contain.sizePaint.description == "size paint")
        #expect(W3C.CSS.Contain.sizeLayoutPaint.description == "size layout paint")
        #expect(W3C.CSS.Contain.layoutPaint.description == "layout paint")
        #expect(W3C.CSS.Contain.layoutStyle.description == "layout style")
        #expect(W3C.CSS.Contain.layoutStylePaint.description == "layout style paint")
        #expect(W3C.CSS.Contain.inlineSizeLayout.description == "inline-size layout")
        #expect(W3C.CSS.Contain.stylePaint.description == "style paint")
    }

    @Test func `intrinsic width and height`() {
        let widths: [W3C.CSS.ContainIntrinsicWidth] = [.none, .length(.px(300)), .auto(.px(300)), .autoNone, .inherit]
        #expect(widths.map(\.description) == ["none", "300px", "auto 300px", "auto none", "inherit"])
        let heights: [W3C.CSS.ContainIntrinsicHeight] = [.none, .length(.px(200)), .auto(.px(200)), .autoNone, .inherit]
        #expect(heights.map(\.description) == ["none", "200px", "auto 200px", "auto none", "inherit"])
    }

    @Test func `intrinsic inline and block size`() {
        let inline: [W3C.CSS.ContainIntrinsicInlineSize] = [.none, .length(.px(300)), .auto(.px(300)), .autoNone, .inherit]
        #expect(inline.map(\.description) == ["none", "300px", "auto 300px", "auto none", "inherit"])
        let block: [W3C.CSS.ContainIntrinsicBlockSize] = [.none, .length(.px(200)), .auto(.px(200)), .autoNone, .inherit]
        #expect(block.map(\.description) == ["none", "200px", "auto 200px", "auto none", "inherit"])
    }

    @Test func `the intrinsic size shorthand`() {
        let values: [W3C.CSS.ContainIntrinsicSize] = [.none, .length(.px(300)), .auto(.px(300)), .autoNone, .inherit]
        #expect(values.map(\.description) == ["none", "300px", "auto 300px", "auto none", "inherit"])
        #expect(W3C.CSS.ContainIntrinsicSize.size(width: .px(300), height: .px(200)).description == "300px 200px")
        let width = W3C.CSS.ContainIntrinsicWidth.auto(.px(300))
        let height = W3C.CSS.ContainIntrinsicHeight.length(.px(200))
        #expect(W3C.CSS.ContainIntrinsicSize.auto(width: width, height: height).description == "auto 300px 200px")
    }

    @Test func `container name and type, and content visibility`() {
        let names: [W3C.CSS.ContainerName] = [.none, .name("card"), .names(["card", "side"]), .unset]
        #expect(names.map(\.description) == ["none", "card", "card side", "unset"])
        let types: [W3C.CSS.ContainerType] = [.normal, .inlineSize, .size, .scrollState, .sizeScrollState, .inlineSizeScrollState, .unset]
        #expect(types.map(\.description) == ["normal", "inline-size", "size", "scroll-state", "size scroll-state", "inline-size scroll-state", "unset"])
        let visibility: [W3C.CSS.ContentVisibility] = [.visible, .hidden, .auto, .unset]
        #expect(visibility.map(\.description) == ["visible", "hidden", "auto", "unset"])
    }
}
