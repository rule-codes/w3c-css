public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderImage: Property {

        case config(Configuration)

        case global(Global)

        public init(
            _ source: Source,
            _ slice: Slice,
            _ width: Width? = nil,
            _ outset: Outset? = nil,
            _ repeat: Repeat? = nil
        ) {
            self = .config(
                Configuration(
                    source: source,
                    slice: slice,
                    width: width,
                    outset: outset,
                    repeat: `repeat`
                )
            )
        }

        public init(
            source: Source,
            slice: Slice,
            width: Width? = nil,
            repeat: Repeat? = nil
        ) {
            self = .config(
                Configuration(
                    source: source,
                    slice: slice,
                    width: width,
                    repeat: `repeat`
                )
            )
        }
    }
}

extension W3C.CSS.BorderImage {
    public static let property: String = "border-image"
}

extension W3C.CSS.BorderImage: CustomStringConvertible {

    public var description: String {
        switch self {
        case .config(let config):
            return config.description

        case .global(let global):
            return global.description
        }
    }
}
