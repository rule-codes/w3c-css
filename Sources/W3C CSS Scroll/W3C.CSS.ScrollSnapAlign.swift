public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ScrollSnapAlign: Property {

        case single(Alignment)

        case blockInline(Alignment, Alignment)

        case global(Global)

    }
}

extension W3C.CSS.ScrollSnapAlign {
    public static let property: String = "scroll-snap-align"

    public var description: String {
        switch self {
        case .single(let alignment):
            return alignment.rawValue

        case .blockInline(let block, let inline):
            return W3C.CSS.Serialization.joined([block, inline], separator: " ") { alignment in alignment.rawValue }

        case .global(let global):
            return global.description
        }
    }

    public static let none: Self = .single(.none)

    public static let start: Self = .single(.start)

    public static let end: Self = .single(.end)

    public static let center: Self = .single(.center)

    public static func blockInline(block: Alignment, inline: Alignment) -> Self {
        .blockInline(block, inline)
    }
}
