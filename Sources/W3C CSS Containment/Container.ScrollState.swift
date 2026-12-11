public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Container {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum ScrollState: Sendable, Hashable {
        case scrollable(ScrollDirection)
        case stuck(ScrollDirection)
        case snapped(ScrollDirection)
    }
}

extension W3C.CSS.Container.ScrollState: CustomStringConvertible {
    public var rawValue: String {
        description
    }

    public var description: String {
        switch self {
        case .scrollable(let direction): "scrollable: \(direction.rawValue)"
        case .stuck(let direction): "stuck: \(direction.rawValue)"
        case .snapped(let direction): "snapped: \(direction.rawValue)"
        }
    }
}
