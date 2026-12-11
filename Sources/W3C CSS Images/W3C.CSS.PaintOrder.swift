public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum PaintOrder: Property {

        case normal

        case custom([PaintLayer])

        case global(Global)
    }
}

extension W3C.CSS.PaintOrder {
    public static let property: String = "paint-order"

}

extension W3C.CSS.PaintOrder: CustomStringConvertible {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .custom(let layers):
            if layers.isEmpty {
                return "normal"
            }

            return W3C.CSS.Serialization.joined(layers, separator: " ") { paintLayer in paintLayer.rawValue }

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.PaintOrder {

    public static func first(_ first: PaintLayer) -> W3C.CSS.PaintOrder {
        .custom([first])
    }

    public static let fill: W3C.CSS.PaintOrder = .first(.fill)

    public static let stroke: W3C.CSS.PaintOrder = .first(.stroke)

    public static let markers: W3C.CSS.PaintOrder = .first(.markers)

    public static func order(_ layers: PaintLayer...) -> W3C.CSS.PaintOrder {
        .custom(layers)
    }
}
