public import W3C_CSS_Images
public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum MaskBorder: Property {

        case config(Configuration)

        case global(Global)

        public init(
            _ source: Source,
            _ slice: Slice,
            _ width: Width? = nil,
            _ outset: Outset? = nil,
            _ repeat: Repeat? = nil,
            _ mode: Mode? = nil
        ) {
            self = .config(
                Configuration(
                    source: source,
                    slice: slice,
                    width: width,
                    outset: outset,
                    repeat: `repeat`,
                    mode: mode
                )
            )
        }

        public init(
            source: Source,
            slice: Slice,
            width: Width? = nil,
            repeat: Repeat? = nil,
            mode: Mode? = nil
        ) {
            self = .config(
                Configuration(
                    source: source,
                    slice: slice,
                    width: width,
                    repeat: `repeat`,
                    mode: mode
                )
            )
        }
    }
}

extension W3C.CSS.MaskBorder {
    public static let property: String = "mask-border"

    public typealias Mode = W3C.CSS.MaskBorderMode
}

extension W3C.CSS.MaskBorder: CustomStringConvertible {

    public var description: String {
        switch self {
        case .config(let config):
            return config.description

        case .global(let global):
            return global.description
        }
    }
}
