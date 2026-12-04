public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public struct AnyPseudoElement: Sendable, Hashable, CustomStringConvertible {
        private let _description: String
        private let _hashValue: Int

        public init<Element: CSSPseudoElement>(_ element: Element) {
            self._description = element.description
            self._hashValue = element.hashValue
        }
    }
}

extension W3C.CSS.AnyPseudoElement {

    public var description: String {
        _description
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(_description)
    }

    public static func == (lhs: W3C.CSS.AnyPseudoElement, rhs: W3C.CSS.AnyPseudoElement) -> Bool {
        lhs._description == rhs._description
    }
}

extension W3C.CSS.AnyPseudoElement {

    public static var before: W3C.CSS.AnyPseudoElement {
        W3C.CSS.AnyPseudoElement(W3C.CSS.Before())
    }

    public static var after: W3C.CSS.AnyPseudoElement {
        W3C.CSS.AnyPseudoElement(W3C.CSS.After())
    }

    public static var firstLine: W3C.CSS.AnyPseudoElement {
        W3C.CSS.AnyPseudoElement(W3C.CSS.FirstLine())
    }

    public static var firstLetter: W3C.CSS.AnyPseudoElement {
        W3C.CSS.AnyPseudoElement(W3C.CSS.FirstLetter())
    }

    public static var selection: W3C.CSS.AnyPseudoElement {
        W3C.CSS.AnyPseudoElement(W3C.CSS.Selection())
    }

    public static var placeholder: W3C.CSS.AnyPseudoElement {
        W3C.CSS.AnyPseudoElement(W3C.CSS.Placeholder())
    }

    public static var marker: W3C.CSS.AnyPseudoElement {
        W3C.CSS.AnyPseudoElement(W3C.CSS.Selector.Pseudo.Element.Marker())
    }

    public static var backdrop: W3C.CSS.AnyPseudoElement {
        W3C.CSS.AnyPseudoElement(W3C.CSS.Backdrop())
    }

    public static var fileSelectorButton: W3C.CSS.AnyPseudoElement {
        W3C.CSS.AnyPseudoElement(W3C.CSS.FileSelectorButton())
    }
}
