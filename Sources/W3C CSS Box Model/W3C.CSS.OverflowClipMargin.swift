public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum OverflowClipMargin: Property {

        case length(Length)

        case visualBox(VisualBox)

        case boxWithLength(VisualBox, Length)

        case global(Global)
    }
}

extension W3C.CSS.OverflowClipMargin {
    public static let property: String = "overflow-clip-margin"

    public var description: String {
        switch self {
        case .length(let length):
            return length.description

        case .visualBox(let visualBox):
            return visualBox.rawValue

        case .boxWithLength(let visualBox, let length):
            return "\(visualBox.rawValue) \(length.description)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.OverflowClipMargin: W3C.CSS.LengthConvertible {

    public static func px(_ value: Double) -> W3C.CSS.OverflowClipMargin {
        .length(.px(value))
    }

    public static func em(_ value: Double) -> W3C.CSS.OverflowClipMargin {
        .length(.em(value))
    }

    public static func rem(_ value: Double) -> W3C.CSS.OverflowClipMargin {
        .length(.rem(value))
    }
}

extension W3C.CSS.OverflowClipMargin: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self = .px(Double(value))
    }

    public init(floatLiteral value: Double) {
        self = .px(value)
    }
}
