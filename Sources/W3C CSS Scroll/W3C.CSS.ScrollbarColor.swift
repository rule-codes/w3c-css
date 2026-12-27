public import W3C_CSS
import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ScrollbarColor: Property {

        case auto

        case colors(thumb: W3C.CSS.Color, track: W3C.CSS.Color)

        case global(Global)

    }
}

extension W3C.CSS.ScrollbarColor {
    public static let property: String = "scrollbar-color"

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .colors(let thumb, let track):
            return "\(thumb.description) \(track.description)"

        case .global(let global):
            return global.description
        }
    }

    public static func named(thumb: W3C.CSS.NamedColor, track: W3C.CSS.NamedColor) -> Self {
        .colors(thumb: .named(thumb), track: .named(track))
    }

    public static func hex(thumb: String, track: String) -> Self {
        .colors(thumb: .hex(thumb), track: .hex(track))
    }

    public static func rgb(
        thumbR: some BinaryInteger,
        thumbG: some BinaryInteger,
        thumbB: some BinaryInteger,
        trackR: some BinaryInteger,
        trackG: some BinaryInteger,
        trackB: some BinaryInteger
    ) -> Self {
        .colors(
            thumb: .rgb(red: thumbR, green: thumbG, blue: thumbB),
            track: .rgb(red: trackR, green: trackG, blue: trackB)
        )
    }
}
