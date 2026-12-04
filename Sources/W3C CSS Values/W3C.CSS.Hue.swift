import Formatter
public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public enum Hue: Sendable, Hashable, AngleConvertible {

        case number(Number)

        case angle(Angle)
    }
}

extension W3C.CSS.Hue {

    /// The hue in degrees, from 0 up to 360; nil where the hue is a calculation.
    public func normalizedDegrees() -> Double? {
        let degrees: Double

        switch self {
        case .number(.literal(let value)):
            degrees = value

        case .number(.calculation):
            return nil

        case .angle(let angle):

            switch angle {
            case .deg(let value):
                degrees = value

            case .grad(let value):
                degrees = value * 0.9

            case .rad(let value):
                degrees = value * 180.0 / .pi

            case .turn(let value):
                degrees = value * 360.0

            case .calculation:
                return nil
            }
        }

        return ((degrees.truncatingRemainder(dividingBy: 360.0)) + 360.0).truncatingRemainder(
            dividingBy: 360.0
        )
    }
}

extension W3C.CSS.Hue: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: IntegerLiteralType) {
        self = .number(.init(value))
    }
}

extension W3C.CSS.Hue: ExpressibleByFloatLiteral {
    public init(floatLiteral value: FloatLiteralType) {
        self = .number(.init(value))
    }
}

extension W3C.CSS.Hue: CustomStringConvertible {

    public var description: String {
        switch self {
        case .number(let number):
            return number.description

        case .angle(let angle):
            return angle.description
        }
    }
}
