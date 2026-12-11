public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Overflow: Property {

        case single(Value)

        case horizontalVertical(Value, Value)

        case global(Global)

        public init(_ value: Value) {
            self = .single(value)
        }

        public init(_ x: Value, _ y: Value) {
            self = .horizontalVertical(x, y)
        }
    }
}

extension W3C.CSS.Overflow {
    public static let property: String = "overflow"

    public static let visible = W3C.CSS.Overflow(.visible)

    public static let hidden = W3C.CSS.Overflow(.hidden)

    public static let scroll = W3C.CSS.Overflow(.scroll)

    public static let auto = W3C.CSS.Overflow(.auto)

    public static let clip = W3C.CSS.Overflow(.clip)

    public var description: String {
        switch self {
        case .single(let value):
            return value.rawValue

        case .horizontalVertical(let x, let y):
            return W3C.CSS.Serialization.joined([x, y], separator: " ") { value in value.rawValue }

        case .global(let global):
            return global.description
        }
    }
}
