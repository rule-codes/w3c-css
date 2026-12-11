public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AnimationRange: Property, LengthPercentageConvertible {

        case single(AnimationRangeValue)

        case startEnd(AnimationRangeValue, AnimationRangeValue)

        case global(Global)
    }
}

extension W3C.CSS.AnimationRange {
    public static let property: String = "animation-range"
}

extension W3C.CSS.AnimationRange {
    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.AnimationRange {
        .single(.lengthPercentage(value))
    }

    public static func namedRange(_ name: W3C.CSS.TimelineRangeName) -> W3C.CSS.AnimationRange {
        return .single(.namedRange(name))
    }

    public static let normal = W3C.CSS.AnimationRange.single(.normal)
}

extension W3C.CSS.AnimationRange: CustomStringConvertible {

    public var description: String {
        switch self {
        case .single(let value):
            return value.description

        case .startEnd(let start, let end):
            return "\(start.description) \(end.description)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.AnimationRangeValue: CustomStringConvertible {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .lengthPercentage(let lp):
            return lp.description

        case .namedRange(let name, let percentage):
            guard let percentage else {
                return name.rawValue
            }
            return "\(name.rawValue) \(percentage.description)"
        }
    }
}
