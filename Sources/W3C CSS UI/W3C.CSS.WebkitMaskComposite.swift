public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum WebkitMaskComposite: Property {

        case operation(CompositeOperation)

        case multiple([CompositeOperation])

        case global(Global)

        public init(_ operation: CompositeOperation) {
            self = .operation(operation)
        }

        public init(_ operations: [CompositeOperation]) {
            self =
                if operations.count == 1 {
                    .operation(operations[0])
                } else {
                    .multiple(operations)
                }
        }
    }
}

extension W3C.CSS.WebkitMaskComposite {
    public static let property: String = "-webkit-mask-composite"

    public var description: String {
        switch self {
        case .operation(let compositeOperation):
            return compositeOperation.rawValue

        case .multiple(let operations):
            return W3C.CSS.Serialization.joined(operations, separator: ", ") { compositeOperation in compositeOperation.rawValue }

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.WebkitMaskComposite {

    public static let clear = W3C.CSS.WebkitMaskComposite(.clear)

    public static let copy = W3C.CSS.WebkitMaskComposite(.copy)

    public static let sourceOver = W3C.CSS.WebkitMaskComposite(.sourceOver)

    public static let sourceIn = W3C.CSS.WebkitMaskComposite(.sourceIn)

    public static let sourceOut = W3C.CSS.WebkitMaskComposite(.sourceOut)

    public static let sourceAtop = W3C.CSS.WebkitMaskComposite(.sourceAtop)

    public static let destinationOver = W3C.CSS.WebkitMaskComposite(.destinationOver)

    public static let destinationIn = W3C.CSS.WebkitMaskComposite(.destinationIn)

    public static let destinationOut = W3C.CSS.WebkitMaskComposite(.destinationOut)

    public static let destinationAtop = W3C.CSS.WebkitMaskComposite(.destinationAtop)

    public static let xor = W3C.CSS.WebkitMaskComposite(.xor)
}
