public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct FileSelectorButton: CSSPseudoElement {
        public init() {}
    }
}

extension W3C.CSS.FileSelectorButton {
    @inlinable public static var name: String { "file-selector-button" }
}
