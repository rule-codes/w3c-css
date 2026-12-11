public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Size: Property {

        case single(Length)

        case double(width: Length, height: Length)

        case keyword(Keyword)

        case auto

        case global(Global)
    }
}

extension W3C.CSS.Size {
    public static let property: String = "size"

}

extension W3C.CSS.Size: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.Size {
        .single(length)
    }
}

extension W3C.CSS.Size: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .single(.px(Double(value)))
    }
}

extension W3C.CSS.Size: ExpressibleByFloatLiteral {

    public init(floatLiteral value: Double) {
        self = .single(.px(value))
    }
}

extension W3C.CSS.Size {

    public static func width(_ width: W3C.CSS.Length) -> Self {
        .single(width)
    }

    public static func height(_ height: W3C.CSS.Length) -> Self {
        .single(height)
    }

    public static func size(width: W3C.CSS.Length, height: W3C.CSS.Length) -> Self {
        .double(width: width, height: height)
    }
}

extension W3C.CSS.Size: CustomStringConvertible {

    public var description: String {
        switch self {
        case .single(let length):
            return length.description

        case .double(let width, let height):
            return "\(width) \(height)"

        case .keyword(let keyword):
            return keyword.rawValue

        case .auto:
            return "auto"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Size {

    public static let maxContent: Self = .keyword(.maxContent)

    public static let minContent: Self = .keyword(.minContent)

    public static let fitContent: Self = .keyword(.fitContent)

    public static let contain: Self = .keyword(.containingBlock)

    public static let cover: Self = .keyword(.cover)
}
