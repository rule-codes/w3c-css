import Testing
import W3C_CSS
import W3C_CSS_Positioning
import W3C_CSS_Values
import W3C_CSS_Visual

@Suite struct `Visual CSS Text Tests` {
    @Test func `aspect-ratio writes a ratio, alone or beside auto`() throws {
        let wide = try W3C.CSS.Ratio(16, 9)

        #expect(W3C.CSS.AspectRatio.property == "aspect-ratio")
        #expect(W3C.CSS.AspectRatio.auto.description == "auto")
        #expect(try W3C.CSS.AspectRatio.ratio(16, 9).description == "16 / 9")
        #expect(try W3C.CSS.AspectRatio.ratio(1.5, 1.0).description == "1.5")
        #expect(W3C.CSS.AspectRatio.square().description == "1")
        #expect(W3C.CSS.AspectRatio.widescreen().description == "16 / 9")
        #expect(W3C.CSS.AspectRatio.autoWithFallback(wide).description == "auto 16 / 9")
        #expect(W3C.CSS.AspectRatio.ratioWithAuto(wide).description == "16 / 9 auto")
        #expect(W3C.CSS.AspectRatio.global(.inherit).description == "inherit")
    }

    @Test func `the keyword properties write their keywords`() {
        let renderings: [W3C.CSS.ImageRendering] = [.auto, .smooth, .crispEdges, .pixelated, .highQuality, .global(.unset)]
        let fits: [W3C.CSS.ObjectFit] = [.contain, .cover, .fill, .none, .scaleDown, .global(.initial)]
        let visibilities: [W3C.CSS.Visibility] = [.visible, .hidden, .collapse, .global(.inherit)]

        #expect(renderings.map(\.description) == ["auto", "smooth", "crisp-edges", "pixelated", "high-quality", "unset"])
        #expect(fits.map(\.description) == ["contain", "cover", "fill", "none", "scale-down", "initial"])
        #expect(visibilities.map(\.description) == ["visible", "hidden", "collapse", "inherit"])
        #expect(W3C.CSS.ImageRendering.property == "image-rendering")
        #expect(W3C.CSS.ObjectFit.property == "object-fit")
        #expect(W3C.CSS.Visibility.property == "visibility")
    }

    @Test func `will-change lists property names with commas`() {
        #expect(W3C.CSS.WillChange.property == "will-change")
        #expect(W3C.CSS.WillChange.auto.description == "auto")
        #expect(W3C.CSS.WillChange.scrollPosition.description == "scroll-position")
        #expect(W3C.CSS.WillChange.contents.description == "contents")
        #expect(W3C.CSS.WillChange.properties(["opacity", "transform"]).description == "opacity, transform")
        #expect(W3C.CSS.WillChange.global(.unset).description == "unset")
    }

    @Test func `object-position takes one or two values`() {
        typealias Position = W3C.CSS.ObjectPosition

        let named: [Position] = [
            .center, .top, .right, .bottom, .left,
            .topLeft, .topCenter, .topRight, .centerLeft, .centerRight, .bottomLeft, .bottomCenter, .bottomRight,
        ]
        #expect(
            named.map(\.description) == [
                "center", "top", "right", "bottom", "left",
                "left top", "center top", "right top", "left center", "right center", "left bottom", "center bottom", "right bottom",
            ]
        )

        let ten: W3C.CSS.LengthPercentage = .px(10)
        let value: Position.Value = .lengthPercentage(ten)

        #expect(Position.property == "object-position")
        #expect(Position.lengthPercentage(ten).description == "10px")
        #expect(Position.objectPosition(value).description == "10px")
        #expect(Position.objectPosition(value, .keyword(.top)).description == "10px top")
        #expect(Position.objectPosition(W3C.CSS.Position.Keyword.center).description == "center")
        #expect(Position.objectPosition(W3C.CSS.Global.inherit).description == "inherit")
        #expect(Position.x(value).description == "10px center")
        #expect(Position.y(value).description == "center 10px")
        #expect(Position.px(10).description == "10px")
        #expect(Position.lengths(value, value).description == "10px 10px")
        #expect(Position.percents(25, 75).description == "25% 75%")
        #expect(Position.symmetric(value).description == "10px 10px")
        #expect(W3C.CSS.ObjectStyle(position: .center).position == .center)
    }
}
