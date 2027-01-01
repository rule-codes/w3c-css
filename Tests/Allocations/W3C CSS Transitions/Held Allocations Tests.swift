#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import Testing
    import W3C_CSS
    import W3C_CSS_Easing
    import W3C_CSS_Syntax
    import W3C_CSS_Transitions
    import W3C_CSS_Values

    private enum Sample {
        static let navigationType: W3C.CSS.ViewTransition.NavigationType = W3C.CSS.ViewTransition.NavigationType.auto
        static let startingStyle: W3C.CSS.StartingStyle = W3C.CSS.StartingStyle()
        static let string: String = "a"
        static let double: Swift.Double = 1.5
        static let color: W3C.CSS.Color = W3C.CSS.Color.currentColor
        static let transitionProperty: W3C.CSS.TransitionProperty = W3C.CSS.TransitionProperty.all
        static let time: W3C.CSS.Time = W3C.CSS.Time.s(Sample.double)
        static let transitionTimingFunction: W3C.CSS.TransitionTimingFunction = W3C.CSS.TransitionTimingFunction.ease
        static let configuration = W3C.CSS.Transition.Configuration(property: Sample.transitionProperty, duration: Sample.time, timingFunction: Sample.transitionTimingFunction)
        static let transition: W3C.CSS.Transition = W3C.CSS.Transition.none
        static let easingFunction: W3C.CSS.EasingFunction = W3C.CSS.EasingFunction.linear
        static let cardinal: Cardinal = 1
        static let viewTransition: W3C.CSS.ViewTransition = W3C.CSS.ViewTransition()
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Rule allocates what its result holds`() {
            Self.record("W3C.CSS.Rule.viewTransition(navigation:)", expected: 1) { Benchmark.consume(W3C.CSS.Rule.viewTransition(navigation: Sample.navigationType)) }
        }

        @Test
        func `W3C.CSS.StartingStyle allocates what its result holds`() {
            Self.record("W3C.CSS.StartingStyle.declaration(_:_:)", expected: 1) { Benchmark.consume(Sample.startingStyle.declaration(Sample.string, Sample.string)) }
            Self.record("W3C.CSS.StartingStyle.opacity(_:)", expected: 1) { Benchmark.consume(Sample.startingStyle.opacity(Sample.double)) }
            Self.record("W3C.CSS.StartingStyle.transform(_:)", expected: 1) { Benchmark.consume(Sample.startingStyle.transform(Sample.string)) }
            Self.record("W3C.CSS.StartingStyle.scale(_:_:)", expected: 1) { Benchmark.consume(Sample.startingStyle.scale(Sample.double, Sample.double)) }
            Self.record("W3C.CSS.StartingStyle.scaleX(_:)", expected: 1) { Benchmark.consume(Sample.startingStyle.scaleX(Sample.double)) }
            Self.record("W3C.CSS.StartingStyle.scaleY(_:)", expected: 1) { Benchmark.consume(Sample.startingStyle.scaleY(Sample.double)) }
            Self.record("W3C.CSS.StartingStyle.backgroundColor(_:)", expected: 1) { Benchmark.consume(Sample.startingStyle.backgroundColor(Sample.color)) }
        }

        @Test
        func `W3C.CSS.Transition.Configuration allocates what its result holds`() {
            Self.record("W3C.CSS.Transition.Configuration.description", expected: 2) { Benchmark.consume(Sample.configuration.description) }
        }

        @Test
        func `W3C.CSS.Transition allocates what its result holds`() {
            Self.record("W3C.CSS.Transition.description", expected: 2) { Benchmark.consume(Sample.transition.description) }
            Self.record("W3C.CSS.Transition.list(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Transition.list(Sample.transition)) }
        }

        @Test
        func `W3C.CSS.TransitionTimingFunction allocates what its result holds`() {
            Self.record("W3C.CSS.TransitionTimingFunction.init(_: EasingFunction)", expected: 1) { Benchmark.consume(W3C.CSS.TransitionTimingFunction(Sample.easingFunction)) }
            Self.record("W3C.CSS.TransitionTimingFunction.cubicBezier(x1:y1:x2:y2:)", expected: 1) {
                Benchmark.consume(W3C.CSS.TransitionTimingFunction.cubicBezier(x1: Sample.double, y1: Sample.double, x2: Sample.double, y2: Sample.double))
            }
            Self.record("W3C.CSS.TransitionTimingFunction.steps(count:position:)", expected: 1) { Benchmark.consume(W3C.CSS.TransitionTimingFunction.steps(count: Sample.cardinal)) }
        }

        @Test
        func `W3C.CSS.ViewTransition allocates what its result holds`() {
            Self.record("W3C.CSS.ViewTransition.navigation(_:)", expected: 1) { Benchmark.consume(Sample.viewTransition.navigation(Sample.navigationType)) }
        }

        @Test
        func `a description makes its buffer and its string`() {
            let behavior = W3C.CSS.TransitionBehavior.allowDiscrete
            let property = W3C.CSS.TransitionProperty("opacity")
            let duration = W3C.CSS.TransitionDuration(.ms(150), .s(0.3))
            let timing = W3C.CSS.TransitionTimingFunction(.ease, .cubicBezier(0.4, 0, 0.2, 1))
            let both = W3C.CSS.Transition.list(
                .custom("opacity", duration: .ms(150)),
                .custom("transform", duration: .s(0.3), timingFunction: .easeOut, delay: .ms(50))
            )
            Self.record("W3C.CSS.Transition.description", expected: 4) { Benchmark.consume(both.description) }
            Self.record("W3C.CSS.TransitionBehavior.description", expected: 2) { Benchmark.consume(behavior.description) }
            Self.record("W3C.CSS.TransitionProperty.description", expected: 2) { Benchmark.consume(property.description) }
            Self.record("W3C.CSS.TransitionDuration.description", expected: 2) { Benchmark.consume(duration.description) }
            Self.record("W3C.CSS.TransitionTimingFunction.description", expected: 4) { Benchmark.consume(timing.description) }
        }

        @Test
        func `a keyword every property accepts is a literal`() {
            Self.record("W3C.CSS.Global.description", expected: 0) { Benchmark.consume(W3C.CSS.Global.inherit.description) }
        }
    }
#endif
