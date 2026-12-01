public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension Container {
    /// A scroll-state feature and the direction it is asked about.
    public enum ScrollState: Sendable, Hashable {
        case scrollable(ScrollDirection)
        case stuck(ScrollDirection)
        case snapped(ScrollDirection)
    }
}

extension Container.ScrollState {
    public var rawValue: String {
        switch self {
        case .scrollable(let direction): "scrollable: \(direction.rawValue)"
        case .stuck(let direction): "stuck: \(direction.rawValue)"
        case .snapped(let direction): "snapped: \(direction.rawValue)"
        }
    }
}
