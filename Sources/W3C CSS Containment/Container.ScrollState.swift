public import W3C_CSS_Shared
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Container {
    /// A scroll-state feature and the direction it is asked about.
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
