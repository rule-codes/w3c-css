public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MaskBorderSlice: Property {

        case all(SliceValue, fill: Middle)

        case verticalHorizontal(SliceValue, SliceValue, fill: Middle)

        case topHorizontalBottom(SliceValue, SliceValue, SliceValue, fill: Middle)

        case topRightBottomLeft(SliceValue, SliceValue, SliceValue, SliceValue, fill: Middle)

        case global(Global)

        public init(_ value: SliceValue, middle fill: Middle = .discarded) {
            self = .all(value, fill: fill)
        }

        public init(_ vertical: SliceValue, _ horizontal: SliceValue, middle fill: Middle = .discarded) {
            self = .verticalHorizontal(vertical, horizontal, fill: fill)
        }

        public init(
            _ top: SliceValue,
            _ horizontal: SliceValue,
            _ bottom: SliceValue,
            middle fill: Middle = .discarded
        ) {
            self = .topHorizontalBottom(top, horizontal, bottom, fill: fill)
        }

        public init(
            _ top: SliceValue,
            _ right: SliceValue,
            _ bottom: SliceValue,
            _ left: SliceValue,
            middle fill: Middle = .discarded
        ) {
            self = .topRightBottomLeft(top, right, bottom, left, fill: fill)
        }
    }
}

extension W3C.CSS.MaskBorderSlice {
    public static let property: String = "mask-border-slice"

    public static func number(_ number: W3C.CSS.Number, middle fill: Middle = .discarded) -> W3C.CSS.MaskBorderSlice {
        return W3C.CSS.MaskBorderSlice(.number(number), middle: fill)
    }

    public static func percentage(_ value: W3C.CSS.Percentage, middle fill: Middle = .discarded) -> W3C.CSS.MaskBorderSlice {
        return W3C.CSS.MaskBorderSlice(.percentage(value), middle: fill)
    }

    public static let `default` = W3C.CSS.MaskBorderSlice(.number(0))
}

extension W3C.CSS.MaskBorderSlice: CustomStringConvertible {

    public var description: String {
        switch self {
        case .all(let value, let fill):
            return combineWithFill(value.description, fill)

        case .verticalHorizontal(let vertical, let horizontal, let fill):
            let values = "\(vertical.description) \(horizontal.description)"
            return combineWithFill(values, fill)

        case .topHorizontalBottom(let top, let horizontal, let bottom, let fill):
            let values = "\(top.description) \(horizontal.description) \(bottom.description)"
            return combineWithFill(values, fill)

        case .topRightBottomLeft(let top, let right, let bottom, let left, let fill):
            let values =
                "\(top.description) \(right.description) \(bottom.description) \(left.description)"
            return combineWithFill(values, fill)

        case .global(let global):
            return global.description
        }
    }

    private func combineWithFill(_ values: String, _ fill: Middle) -> String {
        return fill == .fill ? "\(values) fill" : values
    }
}
