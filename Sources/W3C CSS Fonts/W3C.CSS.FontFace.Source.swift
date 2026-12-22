public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.FontFace {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Source: CustomStringConvertible {

        case local(String)

        case url(String, format: String? = nil, tech: String? = nil)
    }
}

extension W3C.CSS.FontFace.Source {
    public var description: String {
        switch self {
        case .local(let name):
            return W3C.CSSOM.Local(name).description

        case .url(let url, let format, let tech):
            var result = W3C.CSSOM.Url(url).description
            if let format {
                result += " format(\(W3C.CSSOM.String(format)))"
            }
            if let tech {
                result += " tech(\(tech))"
            }
            return result
        }
    }
}

extension W3C.CSS.FontFace.Source: Swift.Sendable {}
extension W3C.CSS.FontFace.Source: Swift.Equatable {}
extension W3C.CSS.FontFace.Source: Swift.Hashable {}
