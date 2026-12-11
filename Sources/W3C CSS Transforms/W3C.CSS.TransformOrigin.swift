public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TransformOrigin: Property {

        case singleValue(Value)

        case twoValues(Value, Value)

        case threeValues(Value, Value, Length)

        case global(Global)
    }
}

extension W3C.CSS.TransformOrigin {
    public static let property: String = "transform-origin"
}

extension W3C.CSS.TransformOrigin {
}

extension W3C.CSS.TransformOrigin.HorizontalKeyword {
    public var description: String {
        switch self {
        case .left: return "left"
        case .center: return "center"
        case .right: return "right"
        }
    }
}

extension W3C.CSS.TransformOrigin.VerticalKeyword {
    public var description: String {
        switch self {
        case .top: return "top"
        case .center: return "center"
        case .bottom: return "bottom"
        }
    }
}

extension W3C.CSS.TransformOrigin: W3C.CSS.LengthPercentageConvertible {
    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.TransformOrigin {
        .singleValue(.init(value))
    }
}

extension W3C.CSS.TransformOrigin {

    public static func value(_ value: Value) -> W3C.CSS.TransformOrigin {
        .singleValue(value)
    }

    public static func values(_ x: Value, _ y: Value) -> W3C.CSS.TransformOrigin {
        .twoValues(x, y)
    }

    public static func values3D(_ x: Value, _ y: Value, _ z: W3C.CSS.Length) -> W3C.CSS.TransformOrigin {
        .threeValues(x, y, z)
    }

    public static func horizontal(_ keyword: HorizontalKeyword) -> Value {
        .horizontalKeyword(keyword)
    }

    public static func vertical(_ keyword: VerticalKeyword) -> Value {
        .verticalKeyword(keyword)
    }
}

extension W3C.CSS.TransformOrigin {

    public static let center: W3C.CSS.TransformOrigin = .singleValue(.horizontalKeyword(.center))

    public static let topLeft: W3C.CSS.TransformOrigin = .twoValues(
        .horizontalKeyword(.left),
        .verticalKeyword(.top)
    )

    public static let topCenter: W3C.CSS.TransformOrigin = .twoValues(
        .horizontalKeyword(.center),
        .verticalKeyword(.top)
    )

    public static let topRight: W3C.CSS.TransformOrigin = .twoValues(
        .horizontalKeyword(.right),
        .verticalKeyword(.top)
    )

    public static let middleLeft: W3C.CSS.TransformOrigin = .twoValues(
        .horizontalKeyword(.left),
        .verticalKeyword(.center)
    )

    public static let middleRight: W3C.CSS.TransformOrigin = .twoValues(
        .horizontalKeyword(.right),
        .verticalKeyword(.center)
    )

    public static let bottomLeft: W3C.CSS.TransformOrigin = .twoValues(
        .horizontalKeyword(.left),
        .verticalKeyword(.bottom)
    )

    public static let bottomCenter: W3C.CSS.TransformOrigin = .twoValues(
        .horizontalKeyword(.center),
        .verticalKeyword(.bottom)
    )

    public static let bottomRight: W3C.CSS.TransformOrigin = .twoValues(
        .horizontalKeyword(.right),
        .verticalKeyword(.bottom)
    )
}

extension W3C.CSS.TransformOrigin.Value: CustomStringConvertible {

    public var description: String {
        switch self {
        case .horizontalKeyword(let keyword):
            return keyword.description

        case .verticalKeyword(let keyword):
            return keyword.description

        case .lengthPercentage(let value):
            return value.description
        }
    }
}

extension W3C.CSS.TransformOrigin: CustomStringConvertible {

    public var description: String {
        switch self {
        case .singleValue(let value):
            return value.description

        case .twoValues(let x, let y):
            return "\(x) \(y)"

        case .threeValues(let x, let y, let z):
            return "\(x) \(y) \(z)"

        case .global(let global):
            return global.description
        }
    }
}
