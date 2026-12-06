public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Media {
    /// A media type: the general category of a device (Media Queries Level 4, section 2.3).
    public enum Category: String, Hashable, Sendable {

        case all

        case print

        case screen
    }
}
