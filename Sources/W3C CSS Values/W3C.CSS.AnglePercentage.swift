public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen
    public enum AnglePercentage: Sendable, Hashable, ExpressibleByIntegerLiteral,
        ExpressibleByFloatLiteral, PercentageConvertible, AngleConvertible
    {

        case angle(Angle)

        case percentage(Percentage)

        public init(integerLiteral value: Int) {
            self = .angle(.deg(Double(value)))
        }

        public init(floatLiteral value: Double) {
            self = .angle(.deg(value))
        }
    }
}

extension W3C.CSS.AnglePercentage: CustomStringConvertible {

    public var description: String {
        switch self {
        case .angle(let angle):
            return angle.description

        case .percentage(let percentage):
            return percentage.description
        }
    }
}
