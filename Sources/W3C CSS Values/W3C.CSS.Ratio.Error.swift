import Formatter
public import W3C
public import W3C_CSS

extension W3C.CSS.Ratio {
    // UNFROZEN: an error; cases and details will be added
    public enum Error: Swift::Error, Sendable {
        case invalidValue(String)
    }
}
