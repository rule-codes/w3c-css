public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AnimationDelay: Property {

        case time(Time)

        case global(Global)
    }
}

extension W3C.CSS.AnimationDelay {
    public static let property: String = "animation-delay"
}

extension W3C.CSS.AnimationDelay {

    public static func s(_ seconds: Double) -> W3C.CSS.AnimationDelay {
        return .time(W3C.CSS.Time.s(seconds))
    }

    public static func ms(_ milliseconds: Double) -> W3C.CSS.AnimationDelay {
        return .time(W3C.CSS.Time.ms(milliseconds))
    }

    public static let zero = W3C.CSS.AnimationDelay.time(W3C.CSS.Time.zero)
}

extension W3C.CSS.AnimationDelay: CustomStringConvertible {

    public var description: String {
        switch self {
        case .time(let time):
            return time.description

        case .global(let global):
            return global.description
        }
    }
}
