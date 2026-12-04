public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
    public enum ScrollerValue: String, Sendable, Hashable, CaseIterable {

        case root

        case nearest

        case `self`
    }
}
