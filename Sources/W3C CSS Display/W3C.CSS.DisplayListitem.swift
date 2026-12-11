public import W3C
public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum DisplayListitem: String, Sendable, Hashable {

        case listItem = "list-item"

        case blockFlowListItem = "block flow list-item"

        case blockFlowRootListItem = "block flow-root list-item"

        case inlineFlowListItem = "inline flow list-item"

        case inlineFlowRootListItem = "inline flow-root list-item"
    }
}

extension W3C.CSS.DisplayListitem: CustomStringConvertible {

    public var description: String {
        return rawValue
    }
}

extension W3C.CSS.DisplayListitemFactory {

    public static func create(outer: W3C.CSS.DisplayOutside, inner: W3C.CSS.DisplayInside) -> W3C.CSS.DisplayListitem {
        switch (outer, inner) {
        case (.block, .flow):
            return .blockFlowListItem

        case (.block, .flowRoot):
            return .blockFlowRootListItem

        case (.inline, .flow):
            return .inlineFlowListItem

        case (.inline, .flowRoot):
            return .inlineFlowRootListItem

        default:

            return .listItem
        }
    }
}
