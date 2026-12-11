public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MaskBorderOutset: Property, LengthConvertible {

        case all(OutsetValue)

        case verticalHorizontal(OutsetValue, OutsetValue)

        case topHorizontalBottom(OutsetValue, OutsetValue, OutsetValue)

        case topRightBottomLeft(OutsetValue, OutsetValue, OutsetValue, OutsetValue)

        case global(Global)

        public init(_ value: OutsetValue) {
            self = .all(value)
        }

        public init(_ vertical: OutsetValue, _ horizontal: OutsetValue) {
            self = .verticalHorizontal(vertical, horizontal)
        }

        public init(_ top: OutsetValue, _ horizontal: OutsetValue, _ bottom: OutsetValue) {
            self = .topHorizontalBottom(top, horizontal, bottom)
        }

        public init(
            _ top: OutsetValue,
            _ right: OutsetValue,
            _ bottom: OutsetValue,
            _ left: OutsetValue
        ) {
            self = .topRightBottomLeft(top, right, bottom, left)
        }
    }
}

extension W3C.CSS.MaskBorderOutset {
    public static let property: String = "mask-border-outset"

    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.MaskBorderOutset {
        .init(.length(length))
    }

    public static func number(_ number: W3C.CSS.Number) -> W3C.CSS.MaskBorderOutset {
        return W3C.CSS.MaskBorderOutset(.number(number))
    }

    public static let `default` = W3C.CSS.MaskBorderOutset(.number(0))
}

extension W3C.CSS.MaskBorderOutset.OutsetValue {

    public var description: String {
        switch self {
        case .length(let length):
            return length.description

        case .number(let number):
            return number.description
        }
    }
}

extension W3C.CSS.MaskBorderOutset: CustomStringConvertible {

    public var description: String {
        switch self {
        case .all(let value):
            return value.description

        case .verticalHorizontal(let vertical, let horizontal):
            return "\(vertical.description) \(horizontal.description)"

        case .topHorizontalBottom(let top, let horizontal, let bottom):
            return "\(top.description) \(horizontal.description) \(bottom.description)"

        case .topRightBottomLeft(let top, let right, let bottom, let left):
            return
                "\(top.description) \(right.description) \(bottom.description) \(left.description)"

        case .global(let global):
            return global.description
        }
    }
}
