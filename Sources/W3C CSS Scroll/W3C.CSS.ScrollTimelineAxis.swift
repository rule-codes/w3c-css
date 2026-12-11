public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ScrollTimelineAxis: Property {

        case axis(Axis)

        case global(Global)

    }
}

extension W3C.CSS.ScrollTimelineAxis {
    public static let property: String = "scroll-timeline-axis"

    public var description: String {
        switch self {
        case .axis(let axis):
            return axis.rawValue

        case .global(let global):
            return global.description
        }
    }

    public static let block: Self = .axis(.block)

    public static let inline: Self = .axis(.inline)

    public static let y: Self = .axis(.y)

    public static let x: Self = .axis(.x)
}
