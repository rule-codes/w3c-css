public import W3C_CSS
import W3C_CSS_Positioning
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ObjectPosition: Property, LengthPercentageConvertible {

        case keyword(W3C.CSS.Position.Keyword)

        case oneValue(Value)

        case twoValues(Value, Value)

        case global(Global)
    }
}

extension W3C.CSS.ObjectPosition {
    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.ObjectPosition {
        .oneValue(.lengthPercentage(value))
    }

    public static let property: String = "object-position"

    public static func objectPosition(_ value: Value) -> W3C.CSS.ObjectPosition {
        .oneValue(value)
    }

    public static func objectPosition(_ horizontal: Value, _ vertical: Value) -> W3C.CSS.ObjectPosition {
        .twoValues(horizontal, vertical)
    }

    public static func objectPosition(_ position: W3C.CSS.Position.Keyword) -> W3C.CSS.ObjectPosition {
        .keyword(position)
    }

    public static func objectPosition(_ global: W3C.CSS.Global) -> W3C.CSS.ObjectPosition {
        .global(global)
    }
}

extension W3C.CSS.ObjectPosition {

    public static let center: W3C.CSS.ObjectPosition = .keyword(.center)

    public static let top: W3C.CSS.ObjectPosition = .keyword(.top)

    public static let right: W3C.CSS.ObjectPosition = .keyword(.right)

    public static let bottom: W3C.CSS.ObjectPosition = .keyword(.bottom)

    public static let left: W3C.CSS.ObjectPosition = .keyword(.left)

    public static let topLeft: W3C.CSS.ObjectPosition = .twoValues(.keyword(.left), .keyword(.top))

    public static let topCenter: W3C.CSS.ObjectPosition = .twoValues(.keyword(.center), .keyword(.top))

    public static let topRight: W3C.CSS.ObjectPosition = .twoValues(.keyword(.right), .keyword(.top))

    public static let centerLeft: W3C.CSS.ObjectPosition = .twoValues(.keyword(.left), .keyword(.center))

    public static let centerRight: W3C.CSS.ObjectPosition = .twoValues(.keyword(.right), .keyword(.center))

    public static let bottomLeft: W3C.CSS.ObjectPosition = .twoValues(.keyword(.left), .keyword(.bottom))

    public static let bottomCenter: W3C.CSS.ObjectPosition = .twoValues(
        .keyword(.center),
        .keyword(.bottom)
    )

    public static let bottomRight: W3C.CSS.ObjectPosition = .twoValues(.keyword(.right), .keyword(.bottom))

    public static func x(_ x: Value) -> W3C.CSS.ObjectPosition {
        .twoValues(x, .keyword(.center))
    }

    public static func y(_ y: Value) -> W3C.CSS.ObjectPosition {
        .twoValues(.keyword(.center), y)
    }

    public static func px(_ value: some BinaryInteger) -> W3C.CSS.ObjectPosition {
        .oneValue(.px(Double(value)))
    }

    public static func lengths(_ x: Value, _ y: Value) -> W3C.CSS.ObjectPosition {
        .twoValues(x, y)
    }

    public static func percents(_ x: W3C.CSS.Percentage, _ y: W3C.CSS.Percentage) -> W3C.CSS.ObjectPosition {
        .twoValues(.percentage(x), .percentage(y))
    }

    public static func symmetric(_ value: Value) -> W3C.CSS.ObjectPosition {
        .twoValues(value, value)
    }
}

extension W3C.CSS.ObjectPosition: CustomStringConvertible {

    public var description: String {
        switch self {
        case .keyword(let keyword):
            return keyword.rawValue

        case .oneValue(let value):
            return value.description

        case .twoValues(let horizontal, let vertical):
            return "\(horizontal) \(vertical)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.ObjectPosition.Value: CustomStringConvertible {

    public var description: String {
        switch self {
        case .keyword(let keyword):
            return keyword.rawValue

        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description
        }
    }
}
