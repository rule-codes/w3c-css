public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ScrollTimeline: Property {

        case none

        case name(CustomIdent)

        case nameAndAxis(CustomIdent, ScrollTimelineAxis.Axis)

        case global(Global)

    }
}

extension W3C.CSS.ScrollTimeline {
    public static let property: String = "scroll-timeline"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .name(let name):
            return name.description

        case .nameAndAxis(let name, let axis):
            return "\(name.description) \(axis.rawValue)"

        case .global(let global):
            return global.description
        }
    }

    public static func named(_ name: String) -> Self {
        .name(W3C.CSS.ScrollTimeline.CustomIdent(rawValue: name))
    }

    public static func named(_ name: String, axis: W3C.CSS.ScrollTimelineAxis.Axis) -> Self {
        .nameAndAxis(W3C.CSS.ScrollTimeline.CustomIdent(rawValue: name), axis)
    }
}

extension W3C.CSS.ScrollTimeline.CustomIdent {
    public var description: String {
        return rawValue
    }
}
