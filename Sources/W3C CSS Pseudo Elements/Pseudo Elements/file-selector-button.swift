public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct FileSelectorButton: PseudoElement {
        public init() {}
    }
}

extension W3C.CSS.FileSelectorButton {
    @inlinable public static var name: String { "file-selector-button" }
}
