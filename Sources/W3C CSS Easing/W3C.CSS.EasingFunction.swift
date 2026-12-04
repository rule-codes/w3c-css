public import W3C_CSS_Shared
public import W3C_CSS_Values
public import W3C_CSS_Variables

extension W3C.CSS {
    public enum EasingFunction: Sendable, Hashable {

        case linear

        case linearPoints([LinearPoint])

        case ease

        case easeIn

        case easeOut

        case easeInOut

        case cubicBezier(Double, Double, Double, Double)

        case stepStart

        case stepEnd

        case steps(Int, StepPosition?)

        /// A custom property in place of the easing function.
        case substitution(W3C.CSS.Substitution)
    }
}

extension W3C.CSS.EasingFunction: W3C.CSS.SubstitutionConvertible {}

extension W3C.CSS.StepPosition {
    public var description: String {
        rawValue
    }
}

extension W3C.CSS.EasingFunction: CustomStringConvertible {

    public var description: String {
        switch self {
        case .linear:
            return "linear"

        case .linearPoints(let points):
            let pointsString = points.map { point in
                guard let percentage = point.percentage else {
                    return point.value.formatted(Formatter.Number())
                }
                return "\(point.value.formatted(Formatter.Number())) \(percentage.description)"
            }.joined(separator: ", ")
            return "linear(\(pointsString))"

        case .ease:
            return "ease"

        case .easeIn:
            return "ease-in"

        case .easeOut:
            return "ease-out"

        case .easeInOut:
            return "ease-in-out"

        case .cubicBezier(let x1, let y1, let x2, let y2):
            return
                "cubic-bezier(\(x1.formatted(Formatter.Number())), \(y1.formatted(Formatter.Number())), \(x2.formatted(Formatter.Number())), \(y2.formatted(Formatter.Number())))"

        case .stepStart:
            return "step-start"

        case .stepEnd:
            return "step-end"

        case .steps(let steps, let position):
            guard let position else {
                return "steps(\(steps))"
            }
            return "steps(\(steps), \(position))"

        case .substitution(let substitution):
            return substitution.description
        }
    }
}
