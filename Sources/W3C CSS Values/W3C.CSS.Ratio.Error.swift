import Formatter
public import W3C
public import W3C_CSS

extension W3C.CSS.Ratio {
    @frozen public enum Error: Swift::Error, Sendable {
        case invalidValue(String)
    }
}
