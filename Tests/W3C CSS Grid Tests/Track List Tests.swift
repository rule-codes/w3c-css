import Testing
import W3C_CSS_Grid
import W3C_CSS_Shared
import W3C_CSS_Values
import W3C_CSS_Variables

extension W3C.CSS.GridTemplateColumns {
    @Suite struct Tracks {
        @Test func `a track is a calculation or a variable`() {
            #expect(W3C.CSS.GridAutoColumns.lengthPercentage(.calculation(.minimum([.length(640, .px), .percentage(86)]))).description == "min(640px, 86%)")
            #expect(W3C.CSS.GridTemplateColumns.tracks([.lengthPercentage(.length(.variable("side"))), .minMax(.px(0), .fr(1))]).description == "var(--side) minmax(0px, 1fr)")
        }

        @Test func `a repeat follows another track`() {
            #expect(W3C.CSS.GridTemplateColumns.tracks([.fr(1.5), .repeat(4, [.fr(1)])]).description == "1.5fr repeat(4, 1fr)")
        }

        @Test func `minmax takes a calculation`() {
            let least = W3C.CSS.MinMaxValue.lengthPercentage(.calculation(.minimum([.length(280, .px), .percentage(100)])))
            #expect(W3C.CSS.GridTemplateColumns.autoFill([.minMax(least, .fr(1))]).description == "repeat(auto-fill, minmax(min(280px, 100%), 1fr))")
        }

        @Test func `a track, a minmax argument and an auto track take a length in the short form`() {
            #expect(W3C.CSS.GridTemplateColumns.tracks([.px(240), .percent(50), .rem(2)]).description == "240px 50% 2rem")
            #expect(W3C.CSS.GridAutoColumns.minMax(.px(0), .fr(1)).description == "minmax(0px, 1fr)")
            #expect(W3C.CSS.GridAutoColumns.px(320).description == "320px")
            #expect(W3C.CSS.GridAutoRows.fr(1).description == "1fr")
            #expect(W3C.CSS.GridAutoRows.rem(4).description == "4rem")
        }
    }
}
