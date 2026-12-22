import Testing
import W3C_CSS
import W3C_CSS_Easing
import W3C_CSS_Transitions
import W3C_CSS_Values

@Suite struct `Transition CSS Text Tests` {
    @Test func `a transition writes property, duration, timing, delay and behavior`() {
        let transition = W3C.CSS.Transition(
            property: .all,
            duration: .s(1),
            timingFunction: .linear,
            delay: .ms(100),
            behavior: .allowDiscrete
        )
        #expect(transition.description == "all 1s linear 100ms allow-discrete")
        #expect(W3C.CSS.Transition.all(duration: .s(0.3)).description == "all 0.3s ease")
        let configuration = W3C.CSS.Transition.Configuration(property: .all, duration: .s(2), timingFunction: .easeOut)
        #expect(configuration.description == "all 2s ease-out")
    }

    @Test func `the behavior`() {
        #expect(W3C.CSS.TransitionBehavior.allowDiscrete.description == "allow-discrete")
        #expect(W3C.CSS.TransitionBehavior.normal.description == "normal")
        #expect(W3C.CSS.TransitionBehavior.initial.description == "initial")
    }

    @Test func `the duration`() {
        let one = W3C.CSS.Time.s(1)
        let two = W3C.CSS.Time.ms(200)
        let none: [W3C.CSS.Time] = []
        #expect(W3C.CSS.TransitionDuration(one).description == "1s")
        #expect(W3C.CSS.TransitionDuration([one, two]).description == "1s, 200ms")
        #expect(W3C.CSS.TransitionDuration(one, two).description == "1s, 200ms")
        #expect(W3C.CSS.TransitionDuration(none).description == "0s")
        #expect(W3C.CSS.TransitionDuration.seconds(1.5).description == "1.5s")
        #expect(W3C.CSS.TransitionDuration.milliseconds(250).description == "250ms")
        let whole: W3C.CSS.TransitionDuration = 2
        let fraction: W3C.CSS.TransitionDuration = 0.5
        #expect(whole.description == "2s")
        #expect(fraction.description == "0.5s")
        #expect(W3C.CSS.TransitionDuration.unset.description == "unset")
    }

    @Test func `the delay`() {
        let one = W3C.CSS.Time.s(1)
        let two = W3C.CSS.Time.ms(200)
        let none: [W3C.CSS.Time] = []
        #expect(W3C.CSS.TransitionDelay(one).description == "1s")
        #expect(W3C.CSS.TransitionDelay([one, two]).description == "1s, 200ms")
        #expect(W3C.CSS.TransitionDelay(one, two).description == "1s, 200ms")
        #expect(W3C.CSS.TransitionDelay(none).description == "0s")
        #expect(W3C.CSS.TransitionDelay.seconds(-1).description == "-1s")
        #expect(W3C.CSS.TransitionDelay.milliseconds(250).description == "250ms")
        let whole: W3C.CSS.TransitionDelay = 2
        let fraction: W3C.CSS.TransitionDelay = 0.5
        #expect(whole.description == "2s")
        #expect(fraction.description == "0.5s")
        #expect(W3C.CSS.TransitionDelay.revert.description == "revert")
    }

    @Test func `the timing function and its keywords`() {
        #expect(W3C.CSS.TransitionTimingFunction.linear.description == "linear")
        #expect(W3C.CSS.TransitionTimingFunction.easeIn.description == "ease-in")
        #expect(W3C.CSS.TransitionTimingFunction.easeOut.description == "ease-out")
        #expect(W3C.CSS.TransitionTimingFunction.easeInOut.description == "ease-in-out")
        #expect(W3C.CSS.TransitionTimingFunction.stepStart.description == "step-start")
        #expect(W3C.CSS.TransitionTimingFunction.stepEnd.description == "step-end")
        #expect(W3C.CSS.TransitionTimingFunction.cubicBezier(x1: 0.1, y1: 0.7, x2: 1, y2: 0.1).description == "cubic-bezier(0.1, 0.7, 1, 0.1)")
        #expect(W3C.CSS.TransitionTimingFunction.steps(count: 4).description == "steps(4, end)")
        #expect(W3C.CSS.TransitionTimingFunction.steps(count: 2, position: .jumpBoth).description == "steps(2, jump-both)")
    }

    @Test func `several timing functions are separated by commas`() {
        let ease = W3C.CSS.EasingFunction.ease
        let linear = W3C.CSS.EasingFunction.linear
        #expect(W3C.CSS.TransitionTimingFunction(ease).description == "ease")
        #expect(W3C.CSS.TransitionTimingFunction([ease, linear]).description == "ease, linear")
        #expect(W3C.CSS.TransitionTimingFunction(ease, linear).description == "ease, linear")
    }
}
