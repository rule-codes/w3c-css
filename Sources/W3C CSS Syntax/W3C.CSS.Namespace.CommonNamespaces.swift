public import W3C_CSS

extension W3C.CSS.Namespace {
    @frozen public struct CommonNamespaces {
    }
}

extension W3C.CSS.Namespace.CommonNamespaces {

    public static let xhtml: W3C.CSSOM.Url = "http://www.w3.org/1999/xhtml"

    public static let svg: W3C.CSSOM.Url = "http://www.w3.org/2000/svg"

    public static let mathML: W3C.CSSOM.Url = "http://www.w3.org/1998/Math/MathML"

    public static let xlink: W3C.CSSOM.Url = "http://www.w3.org/1999/xlink"
}

extension W3C.CSS.Namespace.CommonNamespaces: Swift.Equatable {}
extension W3C.CSS.Namespace.CommonNamespaces: Swift.Hashable {}
