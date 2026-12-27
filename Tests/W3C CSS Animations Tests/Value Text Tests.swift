import Testing
import W3C_CSS
import W3C_CSS_Animations
import W3C_CSS_Easing
import W3C_CSS_Syntax
import W3C_CSS_Values

@Suite struct `Value Text Tests` {
    @Test func `AnimationTimeline is written as CSS spells it`() {
        let values: [W3C.CSS.AnimationTimeline] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `Offset is written as CSS spells it`() {
        let values: [W3C.CSS.Offset] = [.auto, .none, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "none", "inherit"])
    }

    @Test func `OffsetAnchor is written as CSS spells it`() {
        let values: [W3C.CSS.OffsetAnchor] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `OffsetDistance is written as CSS spells it`() {
        let values: [W3C.CSS.OffsetDistance] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `OffsetPath is written as CSS spells it`() {
        let values: [W3C.CSS.OffsetPath] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `OffsetPosition is written as CSS spells it`() {
        let values: [W3C.CSS.OffsetPosition] = [.auto, .global(.inherit)]
        #expect(values.map(\.description) == ["auto", "inherit"])
    }

    @Test func `OffsetRotate is written as CSS spells it`() {
        let values: [W3C.CSS.OffsetRotate] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `TimelineScope is written as CSS spells it`() {
        let values: [W3C.CSS.TimelineScope] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `ViewTimeline is written as CSS spells it`() {
        let values: [W3C.CSS.ViewTimeline] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `ViewTimelineAxis is written as CSS spells it`() {
        let values: [W3C.CSS.ViewTimelineAxis] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `ViewTimelineInset is written as CSS spells it`() {
        let values: [W3C.CSS.ViewTimelineInset] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `ViewTimelineName is written as CSS spells it`() {
        let values: [W3C.CSS.ViewTimelineName] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }

    @Test func `ViewTransitionName is written as CSS spells it`() {
        let values: [W3C.CSS.ViewTransitionName] = [.global(.inherit)]
        #expect(values.map(\.description) == ["inherit"])
    }
}
