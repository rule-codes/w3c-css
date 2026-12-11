public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public enum TimePercentage: Sendable, Hashable, W3C.CSS.PercentageConvertible {

        case time(W3C.CSS.Time)

        case percentage(W3C.CSS.Percentage)
    }
}

extension W3C.CSS.TimePercentage {

    public static func s(_ value: Double) -> W3C.CSS.TimePercentage {
        return .time(.s(value))
    }

    public static func ms(_ value: Double) -> W3C.CSS.TimePercentage {
        return .time(.ms(value))
    }

    public static let zero = W3C.CSS.TimePercentage.time(.zero)

    public static let half = W3C.CSS.TimePercentage.percentage(50)

    public static let full = W3C.CSS.TimePercentage.percentage(100)
}

extension W3C.CSS.TimePercentage: CustomStringConvertible {

    public var description: String {
        switch self {
        case .time(let time):
            return time.description

        case .percentage(let percentage):
            return percentage.description
        }
    }
}

extension W3C.CSS.TimePercentage {

    @_disfavoredOverload
    public static func * (lhs: W3C.CSS.TimePercentage, rhs: Double) -> W3C.CSS.TimePercentage {
        switch lhs {
        case .time(let time):
            return .time(time * rhs)

        case .percentage(let percentage):
            return .percentage(percentage * rhs)
        }
    }

    @_disfavoredOverload
    public static func / (lhs: W3C.CSS.TimePercentage, rhs: Double) -> W3C.CSS.TimePercentage {
        switch lhs {
        case .time(let time):
            return .time(time / rhs)

        case .percentage(let percentage):
            return .percentage(percentage / rhs)
        }
    }
}

extension W3C.CSS.TimePercentage: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .time(W3C.CSS.Time(integerLiteral: value))
    }
}

extension W3C.CSS.TimePercentage: ExpressibleByFloatLiteral {

    public init(floatLiteral value: Double) {
        self = .time(W3C.CSS.Time(floatLiteral: value))
    }
}
