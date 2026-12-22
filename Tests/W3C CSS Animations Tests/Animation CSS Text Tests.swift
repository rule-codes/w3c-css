import Testing
import W3C_CSS
import W3C_CSS_Animations
import W3C_CSS_Easing
import W3C_CSS_Values

@Suite struct `Animation CSS Text Tests` {
    @Test func `the shorthand writes its parts in order, the name last`() {
        let properties = W3C.CSS.AnimationProperties(
            name: .keyframes(named: "slide"),
            duration: .s(3),
            timingFunction: .easeIn,
            delay: .s(1),
            iterationCount: .infinite,
            direction: .alternate,
            fillMode: .both,
            playState: .paused
        )
        #expect(properties.description == "3s ease-in 1s infinite alternate both paused slide")
    }

    @Test func `the later of two parts of one kind is the one written`() {
        let parts: [W3C.CSS.AnimationProperty] = [
            .duration(.s(1)),
            .timingFunction(.linear),
            .delay(.ms(200)),
            .iterationCount(.infinite),
            .direction(.reverse),
            .fillMode(.forwards),
            .playState(.running),
            .name(.keyframes(named: "fade")),
            .duration(.s(2)),
        ]
        let properties = W3C.CSS.AnimationProperties(properties: parts)
        #expect(properties.description == "2s linear 200ms infinite reverse forwards running fade")
    }

    @Test func `an animation without parts is none`() {
        #expect(W3C.CSS.Animation().description == "none")
        #expect(W3C.CSS.AnimationProperties().description == "none")
    }

    @Test func `an animation made of parts is one declaration`() {
        let animation = W3C.CSS.Animation(.duration(.s(1)), .name(.keyframes(named: "fade")))
        #expect(animation.declaration.description == "animation:1s fade")
    }

    @Test func `several animations are separated by commas`() {
        let animations = W3C.CSS.Animation.multiple([
            W3C.CSS.AnimationProperties(name: .keyframes(named: "fade"), duration: .s(1)),
            W3C.CSS.AnimationProperties(name: .keyframes(named: "grow"), duration: .s(2)),
        ])
        #expect(animations.description == "1s fade, 2s grow")
        #expect(W3C.CSS.Animation.none.description == "none")
        #expect(W3C.CSS.Animation.inherit.description == "inherit")
    }

    @Test func `a name given as a string is quoted`() {
        #expect(W3C.CSS.Animation.name("slide").description == "\"slide\"")
        let literal = W3C.CSS.AnimationName(stringLiteral: "'slide'")
        #expect(literal.description == "\"slide\"")
        #expect(W3C.CSS.AnimationName.keyframes(named: "fade-in").description == "fade-in")
    }

    @Test func `timing functions`() {
        #expect(W3C.CSS.AnimationTimingFunction.cubicBezier(0.1, 0.7, 1.0, 0.1).description == "cubic-bezier(0.1, 0.7, 1, 0.1)")
        #expect(W3C.CSS.AnimationTimingFunction.steps(4, .jumpStart).description == "steps(4, jump-start)")
        #expect(W3C.CSS.AnimationTimingFunction.steps(3).description == "steps(3)")
        #expect(W3C.CSS.AnimationTimingFunction.unset.description == "unset")
    }
}
