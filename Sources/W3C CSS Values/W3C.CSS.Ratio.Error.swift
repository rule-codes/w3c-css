public import Formatter
public import W3C
public import W3C_CSS_Shared

extension W3C.CSS.Ratio {
    public enum Error: Swift::Error, Sendable {
        case invalidValue(String)
    }
}
