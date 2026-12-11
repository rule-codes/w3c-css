public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderImageOutset: Property {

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

extension W3C.CSS.BorderImageOutset {
    public static let property: String = "border-image-outset"
}

extension W3C.CSS.BorderImageOutset {
}

extension W3C.CSS.BorderImageOutset.OutsetValue {

    public var description: String {
        switch self {
        case .length(let length):
            return length.description

        case .number(let number):
            return number.description
        }
    }
}

extension W3C.CSS.BorderImageOutset {

    public static func number(_ number: W3C.CSS.Number) -> W3C.CSS.BorderImageOutset {
        return W3C.CSS.BorderImageOutset(.number(number))
    }
}

extension W3C.CSS.BorderImageOutset: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.BorderImageOutset {
        .all(.length(length))
    }
}

extension W3C.CSS.BorderImageOutset: CustomStringConvertible {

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
