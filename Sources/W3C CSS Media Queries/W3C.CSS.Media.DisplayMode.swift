public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.Media {
    public enum DisplayMode: String, Hashable, Sendable {
        case fullscreen
        case standalone
        case minimalUi = "minimal-ui"
        case browser
        case pictureInPicture = "picture-in-picture"
    }
}
