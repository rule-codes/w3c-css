public import W3C
public import W3C_CSS

extension W3C.CSS {
    @frozen public struct SystemColor: RawRepresentable, Sendable, Hashable {
        public var rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension W3C.CSS.SystemColor {

    public static let accentColor = W3C.CSS.SystemColor(rawValue: "AccentColor")

    public static let accentColorText = W3C.CSS.SystemColor(rawValue: "AccentColorText")

    public static let activeText = W3C.CSS.SystemColor(rawValue: "ActiveText")

    public static let buttonBorder = W3C.CSS.SystemColor(rawValue: "ButtonBorder")

    public static let buttonFace = W3C.CSS.SystemColor(rawValue: "ButtonFace")

    public static let buttonText = W3C.CSS.SystemColor(rawValue: "ButtonText")

    public static let canvas = W3C.CSS.SystemColor(rawValue: "Canvas")

    public static let canvasText = W3C.CSS.SystemColor(rawValue: "CanvasText")

    public static let field = W3C.CSS.SystemColor(rawValue: "Field")

    public static let fieldText = W3C.CSS.SystemColor(rawValue: "FieldText")

    public static let grayText = W3C.CSS.SystemColor(rawValue: "GrayText")

    public static let highlight = W3C.CSS.SystemColor(rawValue: "Highlight")

    public static let highlightText = W3C.CSS.SystemColor(rawValue: "HighlightText")

    public static let linkText = W3C.CSS.SystemColor(rawValue: "LinkText")

    public static let mark = W3C.CSS.SystemColor(rawValue: "Mark")

    public static let markText = W3C.CSS.SystemColor(rawValue: "MarkText")

    public static let selectedItem = W3C.CSS.SystemColor(rawValue: "SelectedItem")

    public static let selectedItemText = W3C.CSS.SystemColor(rawValue: "SelectedItemText")

    public static let visitedText = W3C.CSS.SystemColor(rawValue: "VisitedText")

    @available(*, deprecated, message: "Use buttonBorder instead")
    public static let activeBorder = W3C.CSS.SystemColor(rawValue: "ActiveBorder")

    @available(*, deprecated, message: "Use canvas instead")
    public static let activeCaption = W3C.CSS.SystemColor(rawValue: "ActiveCaption")

    @available(*, deprecated, message: "Use canvas instead")
    public static let appWorkspace = W3C.CSS.SystemColor(rawValue: "AppWorkspace")

    @available(*, deprecated, message: "Use canvas instead")
    public static let background = W3C.CSS.SystemColor(rawValue: "Background")

    @available(*, deprecated, message: "Use buttonFace instead")
    public static let buttonHighlight = W3C.CSS.SystemColor(rawValue: "ButtonHighlight")

    @available(*, deprecated, message: "Use buttonFace instead")
    public static let buttonShadow = W3C.CSS.SystemColor(rawValue: "ButtonShadow")

    @available(*, deprecated, message: "Use canvasText instead")
    public static let captionText = W3C.CSS.SystemColor(rawValue: "CaptionText")
}

extension W3C.CSS.SystemColor: CustomStringConvertible {

    public var description: String {
        return rawValue
    }
}
