public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AnimationDuration: Property {

        case auto

        case time(Time)

        case global(Global)
    }
}

extension W3C.CSS.AnimationDuration {
    public static let property: String = "animation-duration"
}

extension W3C.CSS.AnimationDuration {

    public static func s(_ seconds: Double) -> W3C.CSS.AnimationDuration {
        return .time(W3C.CSS.Time.s(Swift.max(0, seconds)))
    }

    public static func ms(_ milliseconds: Double) -> W3C.CSS.AnimationDuration {
        return .time(W3C.CSS.Time.ms(Swift.max(0, milliseconds)))
    }

    public static let zero = W3C.CSS.AnimationDuration.time(W3C.CSS.Time.zero)
}

extension W3C.CSS.AnimationDuration: CustomStringConvertible {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .time(let time):
            return time.description

        case .global(let global):
            return global.description
        }
    }
}
