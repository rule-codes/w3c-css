public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ViewTimeline: Property {

        case name(ViewTimelineName)

        case nameAndAxis(ViewTimelineName, ViewTimelineAxis)

        case global(Global)
    }
}

extension W3C.CSS.ViewTimeline {
    public static let property: String = "view-timeline"
}

extension W3C.CSS.ViewTimeline: CustomStringConvertible {

    public var description: String {
        switch self {
        case .name(let name):
            return name.description

        case .nameAndAxis(let name, let axis):
            return "\(name) \(axis)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.ViewTimeline {

    public static func custom(_ name: String) -> Self {
        return .name(.custom(name))
    }

    public static func custom(_ name: String, _ axis: W3C.CSS.ViewTimelineAxis) -> Self {
        return .nameAndAxis(.custom(name), axis)
    }
}
