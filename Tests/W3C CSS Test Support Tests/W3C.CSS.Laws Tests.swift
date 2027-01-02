import Testing
import W3C
import W3C_CSS
import W3C_CSS_Alignment
import W3C_CSS_Box_Model
import W3C_CSS_Color
import W3C_CSS_Multicolumn
import W3C_CSS_Positioning
import W3C_CSS_Pseudo_Classes
import W3C_CSS_Pseudo_Elements
import W3C_CSS_Syntax
import W3C_CSS_Test_Support
import W3C_CSS_Transforms
import W3C_CSS_Values

@Suite
struct `W3C.CSS.Laws Tests` {

    @Test
    func `a keyword argument keeps apart values that differ`() {
        let substitutions = [W3C.CSS.Substitution("--a"), W3C.CSS.Substitution("--b")]
        let positions = [W3C.CSS.SelfPosition.center, .start]
        let globals = [W3C.CSS.Global.inherit, .unset]
        let baselines = [W3C.CSS.BaselinePosition.first, .last]
        let styles = [W3C.CSS.LineStyle.solid, .dashed]
        for first in 0..<2 {
            for second in 0..<2 {
                #expect(W3C.CSS.Laws.substitution(substitutions[first], substitutions[second], as: W3C.CSS.Color.self))
                #expect(W3C.CSS.Laws.global(globals[first], globals[second], as: W3C.CSS.Scale.self))
                #expect(W3C.CSS.Laws.baseline(baselines[first], baselines[second], as: W3C.CSS.AlignSelf.self))
                #expect(W3C.CSS.Laws.position(positions[first], positions[second], overflow: .safe, as: W3C.CSS.AlignSelf.self))
                #expect(W3C.CSS.Laws.lineStyle(styles[first], styles[second], as: W3C.CSS.ColumnRuleStyle.self))
            }
        }
    }

    @Test
    func `a typed argument keeps apart values that differ`() {
        let calculations = [W3C.CSS.Calculation.length(1, .px), .length(2, .px)]
        let percentages = [W3C.CSS.Percentage.half, .full]
        let numbers = [W3C.CSS.Number.zero, .one]
        let angles = [W3C.CSS.Angle.deg(1), .deg(2)]
        let colors = [W3C.CSS.Color.rgb(red: 1, green: 2, blue: 3), .rgb(red: 3, green: 2, blue: 1)]
        let anchors = [W3C.CSS.Anchor(nil, .top), W3C.CSS.Anchor(nil, .left)]
        let sizes = [W3C.CSS.Anchor.Size(nil, .width), W3C.CSS.Anchor.Size(nil, .height)]
        for first in 0..<2 {
            for second in 0..<2 {
                #expect(W3C.CSS.Laws.calc(calculations[first], calculations[second], as: W3C.CSS.Length.self))
                #expect(W3C.CSS.Laws.percentage(percentages[first], percentages[second], as: W3C.CSS.Calculation.self))
                #expect(W3C.CSS.Laws.number(numbers[first], numbers[second], as: W3C.CSS.Calculation.self))
                #expect(W3C.CSS.Laws.angle(angles[first], angles[second], as: W3C.CSS.Calculation.self))
                #expect(W3C.CSS.Laws.color(colors[first], colors[second], as: W3C.CSS.FloodColor.self))
                #expect(W3C.CSS.Laws.anchor(anchors[first], anchors[second], as: W3C.CSS.Top.self))
                #expect(W3C.CSS.Laws.anchorSize(sizes[first], sizes[second], as: W3C.CSS.Height.self))
                #expect(W3C.CSS.Laws.length(Double(first), Double(second), .em, as: W3C.CSS.Length.self))
            }
        }
    }

    @Test
    func `a length or percentage is the same either way it is written`() {
        #expect(W3C.CSS.Laws.lengthPercentage(.px(4), .half, as: W3C.CSS.VerticalAlign.self))
    }

    @Test
    func `a property declares its own description`() {
        #expect(W3C.CSS.Laws.declaration(W3C.CSS.AlignSelf.position(nil, .center)))
    }

    @Test
    func `a rule renders as it is held`() {
        let rule = W3C.CSS.Rule.Property.define("--a")
        #expect(W3C.CSS.Laws.equality(rule, rule.syntax("*")))
        #expect(W3C.CSS.Laws.equality(rule, .define("--a")))
        #expect(W3C.CSS.Laws.descriptors(rule, [.init(name: .init("inherits"), value: "false")]))
    }

    @Test
    func `a pseudo element and a pseudo class open with their colons`() {
        #expect(W3C.CSS.Laws.element(W3C.CSS.Before()))
        #expect(W3C.CSS.Laws.matching(W3C.CSS.Scope()))
    }
}
