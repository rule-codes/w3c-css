public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FontVariantNumeric: Property {

        case normal

        case options([NumericOption])

        case global(Global)

        public init(_ options: [NumericOption]) {
            self =
                if options.isEmpty {
                    .normal
                } else {
                    .options(options)
                }
        }

        public init(_ options: NumericOption...) {
            self.init(options)
        }
    }
}

extension W3C.CSS.FontVariantNumeric {
    public static let property: String = "font-variant-numeric"
}

extension W3C.CSS.FontVariantNumeric: CustomStringConvertible {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .options(let options):
            return W3C.CSS.Serialization.joined(options, separator: " ") { numericOption in numericOption.rawValue }

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.FontVariantNumeric {

    public static var financial: W3C.CSS.FontVariantNumeric {
        .options([.liningNums, .tabularNums, .slashedZero])
    }

    public static var traditional: W3C.CSS.FontVariantNumeric {
        .options([.oldstyleNums, .proportionalNums])
    }

    public static var modern: W3C.CSS.FontVariantNumeric {
        .options([.liningNums, .proportionalNums])
    }

    public static var fractions: W3C.CSS.FontVariantNumeric {
        .options([.liningNums, .diagonalFractions])
    }

    public static var tabular: W3C.CSS.FontVariantNumeric {
        .options([.tabularNums, .liningNums])
    }
}
