public import W3C_CSS_Shared

extension W3C.CSS {
    public enum FontVariantEastAsian: Property {

        case normal

        case single(EastAsianVariantValue)

        case combined([EastAsianVariantValue])

        case global(Global)

        public init(_ values: [EastAsianVariantValue]) {
            self =
                if values.isEmpty {
                    .normal
                } else if values.count == 1, let value = values.first {
                    .single(value)
                } else {
                    .combined(values)
                }
        }

        public init(_ values: EastAsianVariantValue...) {
            self.init(values)
        }
    }
}

extension W3C.CSS.FontVariantEastAsian {
    public static let property: String = "font-variant-east-asian"
}

extension W3C.CSS.FontVariantEastAsian: CustomStringConvertible {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .single(let value):
            return value.rawValue

        case .combined(let values):
            return values.map { eastAsianVariantValue in eastAsianVariantValue.rawValue }.joined(separator: " ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.FontVariantEastAsian {

    public static var rubyTraditional: W3C.CSS.FontVariantEastAsian {
        .combined([.ruby, .traditional])
    }

    public static var rubySimplified: W3C.CSS.FontVariantEastAsian {
        .combined([.ruby, .simplified])
    }

    public static var fullWidthJis90: W3C.CSS.FontVariantEastAsian {
        .combined([.fullWidth, .jis90])
    }

    public static var rubyFullWidthJis04: W3C.CSS.FontVariantEastAsian {
        .combined([.ruby, .fullWidth, .jis04])
    }
}
