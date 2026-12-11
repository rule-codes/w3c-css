public import W3C_CSS
public import W3C_CSS_Lists
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Content: Property {

        case normal

        case none

        case text(W3C.CSSOM.String)

        case image(W3C.CSSOM.Url)

        case counter(name: String, style: ListStyleType? = nil)

        case counters(name: String, separator: String, style: ListStyleType? = nil)

        case attr(name: String)

        case openQuote

        case closeQuote

        case noOpenQuote

        case noCloseQuote

        case list([Content])

        case imageWithAlt(image: W3C.CSSOM.Url, alt: W3C.CSSOM.String)

        case global(Global)
    }
}

extension W3C.CSS.Content {
    public static let property: String = "content"

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .none:
            return "none"

        case .text(let string):
            return string.description

        case .image(let url):
            return "\(url)"

        case .counter(let name, nil):
            return "counter(\(W3C.CSSOM.Ident(name)))"

        case .counter(let name, let style?):
            return "counter(\(W3C.CSSOM.Ident(name)), \(style.description))"

        case .counters(let name, let separator, nil):
            return "counters(\(W3C.CSSOM.Ident(name)), \(W3C.CSSOM.String(separator)))"

        case .counters(let name, let separator, let style?):
            return "counters(\(W3C.CSSOM.Ident(name)), \(W3C.CSSOM.String(separator)), \(style.description))"

        case .attr(let name):
            return "attr(\(W3C.CSSOM.Ident(name)))"

        case .openQuote:
            return "open-quote"

        case .closeQuote:
            return "close-quote"

        case .noOpenQuote:
            return "no-open-quote"

        case .noCloseQuote:
            return "no-close-quote"

        case .list(let items):
            return W3C.CSS.Serialization.joined(items, separator: " ")

        case .imageWithAlt(let image, let alt):
            return "\(image) / \(alt)"

        case .global(let value):
            return value.description
        }
    }
}
