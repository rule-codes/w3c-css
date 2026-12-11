public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ViewTimelineAxis: Property {

        case block

        case inline

        case y

        case x

        case global(Global)
    }
}

extension W3C.CSS.ViewTimelineAxis {
    public static let property: String = "view-timeline-axis"
}

extension W3C.CSS.ViewTimelineAxis: CustomStringConvertible {

    public var description: String {
        switch self {
        case .block:
            return "block"

        case .inline:
            return "inline"

        case .y:
            return "y"

        case .x:
            return "x"

        case .global(let global):
            return global.description
        }
    }
}
