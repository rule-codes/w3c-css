import Testing
import W3C_CSS
import W3C_CSS_Animations
import W3C_CSS_Values

@Suite struct `Timeline CSS Text Tests` {
    @Test func `the timeline of an animation`() {
        #expect(W3C.CSS.AnimationTimeline.none.description == "none")
        #expect(W3C.CSS.AnimationTimeline.auto.description == "auto")
        #expect(W3C.CSS.AnimationTimeline.named("--cards").description == "--cards")
        #expect(W3C.CSS.AnimationTimeline.scroll().description == "scroll()")
        #expect(W3C.CSS.AnimationTimeline.scroll(.`self`, .block).description == "scroll(self block)")
        #expect(W3C.CSS.AnimationTimeline.view().description == "view()")
        let inset = W3C.CSS.ViewTimelineInset.double(.length(.px(10)), .auto)
        #expect(W3C.CSS.AnimationTimeline.view(.inline, inset).description == "view(inline 10px auto)")
    }

    @Test func `the scope lists its names with commas`() {
        let name: String = "cards"
        let names: [String] = ["cards", "--hero"]
        #expect(W3C.CSS.TimelineScope.none.description == "none")
        #expect(W3C.CSS.TimelineScope.all.description == "all")
        #expect(W3C.CSS.TimelineScope.custom(name).description == "--cards")
        #expect(W3C.CSS.TimelineScope.multiple(names).description == "--cards, --hero")
    }

    @Test func `the view timeline, its name and its axis`() {
        let name: String = "cards"
        #expect(W3C.CSS.ViewTimeline.custom(name).description == "--cards")
        #expect(W3C.CSS.ViewTimeline.custom(name, .inline).description == "--cards inline")
        #expect(W3C.CSS.ViewTimelineName.custom(name).description == "--cards")
        #expect(W3C.CSS.ViewTimelineName.none.description == "none")
        let axes: [W3C.CSS.ViewTimelineAxis] = [.block, .inline, .y, .x]
        #expect(axes.map(\.description) == ["block", "inline", "y", "x"])
    }

    @Test func `the view timeline inset`() {
        #expect(W3C.CSS.ViewTimelineInset.auto().description == "auto")
        #expect(W3C.CSS.ViewTimelineInset.length(.px(10)).description == "10px")
        #expect(W3C.CSS.ViewTimelineInset.double(.percentage(.init(10.0)), .length(.px(5))).description == "10% 5px")
    }

    @Test func `the view transition name`() {
        let name: String = "header"
        #expect(W3C.CSS.ViewTransitionName.custom(name).description == "header")
        #expect(W3C.CSS.ViewTransitionName.none.description == "none")
    }
}
