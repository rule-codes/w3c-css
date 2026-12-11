public import W3C_CSS
import W3C_CSS_Values
import W3C_CSS_Variables

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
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

        case substitution(W3C.CSS.Substitution)
    }
}

extension W3C.CSS.EasingFunction: W3C.CSS.SubstitutionConvertible {}

extension W3C.CSS.StepPosition {
    public var description: String {
        rawValue
    }
}

extension W3C.CSS.EasingFunction: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ function: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        switch function {
        case .linear:
            W3C.CSS.Serialization.append("linear", into: &buffer)

        case .linearPoints(let points):
            W3C.CSS.Serialization.append("linear(", into: &buffer)
            for index in points.indices {
                if index > points.startIndex { W3C.CSS.Serialization.append(", ", into: &buffer) }
                W3C.CSS.Serialization.append(points[index].value, into: &buffer)
                if let percentage = points[index].percentage {
                    W3C.CSS.Serialization.append(" ", into: &buffer)
                    W3C.CSS.Percentage.serialize(percentage, into: &buffer)
                }
            }
            W3C.CSS.Serialization.append(")", into: &buffer)

        case .ease:
            W3C.CSS.Serialization.append("ease", into: &buffer)

        case .easeIn:
            W3C.CSS.Serialization.append("ease-in", into: &buffer)

        case .easeOut:
            W3C.CSS.Serialization.append("ease-out", into: &buffer)

        case .easeInOut:
            W3C.CSS.Serialization.append("ease-in-out", into: &buffer)

        case .cubicBezier(let x1, let y1, let x2, let y2):
            W3C.CSS.Serialization.append("cubic-bezier(", into: &buffer)
            W3C.CSS.Serialization.append(x1, into: &buffer)
            W3C.CSS.Serialization.append(", ", into: &buffer)
            W3C.CSS.Serialization.append(y1, into: &buffer)
            W3C.CSS.Serialization.append(", ", into: &buffer)
            W3C.CSS.Serialization.append(x2, into: &buffer)
            W3C.CSS.Serialization.append(", ", into: &buffer)
            W3C.CSS.Serialization.append(y2, into: &buffer)
            W3C.CSS.Serialization.append(")", into: &buffer)

        case .stepStart:
            W3C.CSS.Serialization.append("step-start", into: &buffer)

        case .stepEnd:
            W3C.CSS.Serialization.append("step-end", into: &buffer)

        case .steps(let steps, let position):
            W3C.CSS.Serialization.append("steps(", into: &buffer)
            W3C.CSS.Serialization.append(steps, into: &buffer)
            if let position {
                W3C.CSS.Serialization.append(", ", into: &buffer)
                W3C.CSS.Serialization.append(position.description, into: &buffer)
            }
            W3C.CSS.Serialization.append(")", into: &buffer)

        case .substitution(let substitution):
            W3C.CSS.Substitution.serialize(substitution, into: &buffer)
        }
    }
}

extension W3C.CSS.EasingFunction: CustomStringConvertible {
    public var description: String { String(self) }
}
