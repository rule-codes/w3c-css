import Testing
public import W3C
public import W3C_CSS_Shared
import W3C_CSS_Values

@testable import W3C_CSS_Easing

enum `EasingFunction Tests` {}

extension `EasingFunction Tests` {
    @Suite
    struct `EasingFunction - Predefined Values` {
        @Test(arguments: [
            (W3C.CSS.EasingFunction.linear, "linear"),
            (W3C.CSS.EasingFunction.ease, "ease"),
            (W3C.CSS.EasingFunction.easeIn, "ease-in"),
            (W3C.CSS.EasingFunction.easeOut, "ease-out"),
            (W3C.CSS.EasingFunction.easeInOut, "ease-in-out"),
            (W3C.CSS.EasingFunction.stepStart, "step-start"),
            (W3C.CSS.EasingFunction.stepEnd, "step-end"),
        ])
        func `predefined easing functions render correctly`(
            easing: W3C.CSS.EasingFunction,
            expected: String
        ) {
            #expect(easing.description == expected)
        }
    }
}

extension `EasingFunction Tests` {
    @Suite
    struct `EasingFunction - Cubic Bezier` {
        @Test func `cubic bezier with standard values`() {
            let bezier = W3C.CSS.EasingFunction.cubicBezier(0.42, 0, 0.58, 1)
            #expect(bezier.description == "cubic-bezier(0.42, 0, 0.58, 1)")
        }

        @Test func `cubic bezier with different values`() {
            let bezier2 = W3C.CSS.EasingFunction.cubicBezier(0.25, 0.1, 0.25, 1)
            #expect(bezier2.description == "cubic-bezier(0.25, 0.1, 0.25, 1)")
        }

        @Test(arguments: [
            (0.0, 0.0, 1.0, 1.0, "cubic-bezier(0, 0, 1, 1)"),
            (0.5, 0.5, 0.5, 0.5, "cubic-bezier(0.5, 0.5, 0.5, 0.5)"),
            (1.0, 0.0, 0.0, 1.0, "cubic-bezier(1, 0, 0, 1)"),
        ])
        func `cubic bezier with various control points`(
            x1: Double,
            y1: Double,
            x2: Double,
            y2: Double,
            expected: String
        ) {
            let bezier = W3C.CSS.EasingFunction.cubicBezier(x1, y1, x2, y2)
            #expect(bezier.description == expected)
        }
    }
}

extension `EasingFunction Tests` {
    @Suite
    struct `EasingFunction - Steps Basic` {
        @Test func `steps without position`() {
            let steps1 = W3C.CSS.EasingFunction.steps(4, nil)
            #expect(steps1.description == "steps(4)")
        }

        @Test(arguments: [
            (2, "steps(2)"),
            (5, "steps(5)"),
            (10, "steps(10)"),
            (1, "steps(1)"),
        ])
        func `steps with different counts`(
            count: Int,
            expected: String
        ) {
            let steps = W3C.CSS.EasingFunction.steps(count, nil)
            #expect(steps.description == expected)
        }
    }
}

extension `EasingFunction Tests` {
    @Suite
    struct `EasingFunction - Steps with Position` {
        @Test func `steps with start position`() {
            let steps = W3C.CSS.EasingFunction.steps(3, .start)
            #expect(steps.description == "steps(3, start)")
        }

        @Test func `steps with end position`() {
            let steps = W3C.CSS.EasingFunction.steps(4, .end)
            #expect(steps.description == "steps(4, end)")
        }

        @Test func `steps with jump-none position`() {
            let steps = W3C.CSS.EasingFunction.steps(2, .jumpNone)
            #expect(steps.description == "steps(2, jump-none)")
        }

        @Test func `steps with jump-both position`() {
            let steps = W3C.CSS.EasingFunction.steps(5, .jumpBoth)
            #expect(steps.description == "steps(5, jump-both)")
        }

        @Test func `steps with jump-start position`() {
            let steps = W3C.CSS.EasingFunction.steps(3, .jumpStart)
            #expect(steps.description == "steps(3, jump-start)")
        }

        @Test func `steps with jump-end position`() {
            let steps = W3C.CSS.EasingFunction.steps(3, .jumpEnd)
            #expect(steps.description == "steps(3, jump-end)")
        }
    }
}

extension `EasingFunction Tests` {
    @Suite
    struct `EasingFunction - Linear Points` {
        @Test func `linear points with simple values`() {
            let points = [
                W3C.CSS.LinearPoint(value: 0),
                W3C.CSS.LinearPoint(value: 0.5, percentage: W3C.CSS.Percentage(50)),
                W3C.CSS.LinearPoint(value: 1),
            ]

            let linearPoints = W3C.CSS.EasingFunction.linearPoints(points)
            #expect(linearPoints.description == "linear(0, 0.5 50%, 1)")
        }

        @Test func `linear points with only values`() {
            let points = [
                W3C.CSS.LinearPoint(value: 0),
                W3C.CSS.LinearPoint(value: 0.25),
                W3C.CSS.LinearPoint(value: 0.75),
                W3C.CSS.LinearPoint(value: 1),
            ]

            let linearPoints = W3C.CSS.EasingFunction.linearPoints(points)
            #expect(linearPoints.description == "linear(0, 0.25, 0.75, 1)")
        }

        @Test func `linear points with all percentages`() {
            let points = [
                W3C.CSS.LinearPoint(value: 0, percentage: W3C.CSS.Percentage(0)),
                W3C.CSS.LinearPoint(value: 0.5, percentage: W3C.CSS.Percentage(50)),
                W3C.CSS.LinearPoint(value: 1, percentage: W3C.CSS.Percentage(100)),
            ]

            let linearPoints = W3C.CSS.EasingFunction.linearPoints(points)
            #expect(linearPoints.description == "linear(0 0%, 0.5 50%, 1 100%)")
        }

        @Test func `linear points with two points`() {
            let points = [
                W3C.CSS.LinearPoint(value: 0),
                W3C.CSS.LinearPoint(value: 1),
            ]

            let linearPoints = W3C.CSS.EasingFunction.linearPoints(points)
            #expect(linearPoints.description == "linear(0, 1)")
        }
    }
}

extension `EasingFunction Tests` {
    @Suite
    struct `EasingFunction - Step Position Values` {
        @Test(arguments: [
            (W3C.CSS.StepPosition.start, "start"),
            (W3C.CSS.StepPosition.end, "end"),
            (W3C.CSS.StepPosition.jumpStart, "jump-start"),
            (W3C.CSS.StepPosition.jumpEnd, "jump-end"),
            (W3C.CSS.StepPosition.jumpNone, "jump-none"),
            (W3C.CSS.StepPosition.jumpBoth, "jump-both"),
        ])
        func `step position values render correctly`(
            position: W3C.CSS.StepPosition,
            expected: String
        ) {
            #expect(position.description == expected)
        }
    }
}

extension `EasingFunction Tests` {
    @Suite
    struct `EasingFunction - Linear Point` {
        @Test func `linear point without percentage`() {
            let point1 = W3C.CSS.LinearPoint(value: 0.5)
            #expect(point1.value == 0.5)
            #expect(point1.percentage == nil)
        }

        @Test func `linear point with percentage`() {
            let point2 = W3C.CSS.LinearPoint(value: 0.75, percentage: W3C.CSS.Percentage(75))
            #expect(point2.value == 0.75)
            #expect(point2.percentage == .literal(75))
        }

        @Test(arguments: [
            (0.0, nil),
            (1.0, nil),
            (0.5, 50),
            (0.25, 25),
            (0.75, 75),
        ])
        func `linear point initialization`(
            value: Double,
            percentageValue: Int?
        ) {
            let percentage = percentageValue.map { W3C.CSS.Percentage($0) }
            let point = W3C.CSS.LinearPoint(value: value, percentage: percentage)
            #expect(point.value == value)
            #expect(point.percentage == percentageValue.map { W3C.CSS.Percentage($0) })
        }
    }
}

extension `EasingFunction Tests` {
    @Suite
    struct `EasingFunction - Hashable Conformance` {
        @Test func `equal predefined easings are equal`() {
            #expect(W3C.CSS.EasingFunction.linear == W3C.CSS.EasingFunction.linear)
            #expect(W3C.CSS.EasingFunction.ease == W3C.CSS.EasingFunction.ease)
        }

        @Test func `different predefined easings are not equal`() {
            #expect(W3C.CSS.EasingFunction.ease != W3C.CSS.EasingFunction.easeIn)
            #expect(W3C.CSS.EasingFunction.linear != W3C.CSS.EasingFunction.easeOut)
        }

        @Test func `equal cubic beziers are equal`() {
            #expect(
                W3C.CSS.EasingFunction.cubicBezier(0.42, 0, 0.58, 1)
                    == W3C.CSS.EasingFunction.cubicBezier(0.42, 0, 0.58, 1)
            )
        }

        @Test func `different cubic beziers are not equal`() {
            #expect(
                W3C.CSS.EasingFunction.cubicBezier(0.42, 0, 0.58, 1)
                    != W3C.CSS.EasingFunction.cubicBezier(0.25, 0.1, 0.25, 1)
            )
        }

        @Test func `equal steps are equal`() {
            #expect(W3C.CSS.EasingFunction.steps(4, .end) == W3C.CSS.EasingFunction.steps(4, .end))
            #expect(W3C.CSS.EasingFunction.steps(3, nil) == W3C.CSS.EasingFunction.steps(3, nil))
        }

        @Test func `different steps are not equal`() {
            #expect(W3C.CSS.EasingFunction.steps(4, .end) != W3C.CSS.EasingFunction.steps(4, .start))
            #expect(W3C.CSS.EasingFunction.steps(4, .end) != W3C.CSS.EasingFunction.steps(3, .end))
        }

        @Test func `different easing types are not equal`() {
            #expect(W3C.CSS.EasingFunction.linear != W3C.CSS.EasingFunction.steps(4, nil))
            #expect(W3C.CSS.EasingFunction.cubicBezier(0.42, 0, 0.58, 1) != W3C.CSS.EasingFunction.ease)
        }
    }
}

extension `EasingFunction Tests` {
    @Suite
    struct `EasingFunction - CSS Property Usage` {
        @Test func `easing in transition-timing-function property`() {
            let transition = "transition-timing-function: \(W3C.CSS.EasingFunction.easeInOut)"
            #expect(transition == "transition-timing-function: ease-in-out")
        }

        @Test func `cubic bezier in animation-timing-function property`() {
            let animation = "animation-timing-function: \(W3C.CSS.EasingFunction.cubicBezier(0.42, 0, 0.58, 1))"
            #expect(animation == "animation-timing-function: cubic-bezier(0.42, 0, 0.58, 1)")
        }

        @Test func `steps in transition property`() {
            let transition = "transition: opacity 1s \(W3C.CSS.EasingFunction.steps(4, .end))"
            #expect(transition == "transition: opacity 1s steps(4, end)")
        }

        @Test func `linear points in animation property`() {
            let points = [
                W3C.CSS.LinearPoint(value: 0),
                W3C.CSS.LinearPoint(value: 1),
            ]
            let animation = "animation-timing-function: \(W3C.CSS.EasingFunction.linearPoints(points))"
            #expect(animation == "animation-timing-function: linear(0, 1)")
        }
    }
}

extension `EasingFunction Tests` {
    @Suite
    struct `EasingFunction - Edge Cases` {
        @Test func `cubic bezier with zero values`() {
            let bezier = W3C.CSS.EasingFunction.cubicBezier(0, 0, 0, 0)
            #expect(bezier.description == "cubic-bezier(0, 0, 0, 0)")
        }

        @Test func `cubic bezier with one values`() {
            let bezier = W3C.CSS.EasingFunction.cubicBezier(1, 1, 1, 1)
            #expect(bezier.description == "cubic-bezier(1, 1, 1, 1)")
        }

        @Test func `steps with count of 1`() {
            let steps = W3C.CSS.EasingFunction.steps(1, nil)
            #expect(steps.description == "steps(1)")
        }

        @Test func `steps with large count`() {
            let steps = W3C.CSS.EasingFunction.steps(100, .start)
            #expect(steps.description == "steps(100, start)")
        }

        @Test func `linear points with single point`() {
            let points = [W3C.CSS.LinearPoint(value: 0.5)]
            let linearPoints = W3C.CSS.EasingFunction.linearPoints(points)
            #expect(linearPoints.description == "linear(0.5)")
        }

        @Test func `linear points with many points`() {
            let points = [
                W3C.CSS.LinearPoint(value: 0),
                W3C.CSS.LinearPoint(value: 0.2),
                W3C.CSS.LinearPoint(value: 0.4),
                W3C.CSS.LinearPoint(value: 0.6),
                W3C.CSS.LinearPoint(value: 0.8),
                W3C.CSS.LinearPoint(value: 1),
            ]
            let linearPoints = W3C.CSS.EasingFunction.linearPoints(points)
            #expect(linearPoints.description == "linear(0, 0.2, 0.4, 0.6, 0.8, 1)")
        }

        @Test func `cubic bezier with negative values`() {
            let bezier = W3C.CSS.EasingFunction.cubicBezier(-0.5, 0, 0.5, 1.5)
            #expect(bezier.description == "cubic-bezier(-0.5, 0, 0.5, 1.5)")
        }

        @Test func `linear point with zero value`() {
            let point = W3C.CSS.LinearPoint(value: 0, percentage: W3C.CSS.Percentage(0))
            #expect(point.value == 0)
            #expect(point.percentage == .literal(0))
        }

        @Test func `linear point with one value`() {
            let point = W3C.CSS.LinearPoint(value: 1, percentage: W3C.CSS.Percentage(100))
            #expect(point.value == 1)
            #expect(point.percentage == .literal(100))
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `EasingFunction - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `predefined easing creation 100K times`() {
            (0..<100_000).forEach { i in
                let _ = (i % 2 == 0) ? W3C.CSS.EasingFunction.ease : W3C.CSS.EasingFunction.linear
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `cubic bezier creation 100K times`() {
            (0..<100_000).forEach { i in
                let val = Double(i % 100) / 100.0
                _ = W3C.CSS.EasingFunction.cubicBezier(val, 0, 1 - val, 1)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `steps creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = W3C.CSS.EasingFunction.steps((i % 10) + 1, nil)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `easing comparison 100K times`() {
            let easing1 = W3C.CSS.EasingFunction.cubicBezier(0.42, 0, 0.58, 1)
            (0..<100_000).forEach { i in
                let val = Double(i % 100) / 100.0
                _ = easing1 == W3C.CSS.EasingFunction.cubicBezier(val, 0, 1 - val, 1)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `linear points creation 10K times`() {
            for _ in 0..<10_000 {
                let points = [
                    W3C.CSS.LinearPoint(value: 0),
                    W3C.CSS.LinearPoint(value: 0.5, percentage: W3C.CSS.Percentage(50)),
                    W3C.CSS.LinearPoint(value: 1),
                ]
                _ = W3C.CSS.EasingFunction.linearPoints(points)
            }
        }
    }
}
