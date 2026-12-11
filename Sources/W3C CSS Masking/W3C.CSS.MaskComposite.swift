public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MaskComposite: Property {

        case add

        case subtract

        case intersect

        case exclude

        case multiple([CompositeOperation])

        case global(Global)
    }
}

extension W3C.CSS.MaskComposite {
    public static let property: String = "mask-composite"

}

extension W3C.CSS.MaskComposite: CustomStringConvertible {

    public var description: String {
        switch self {
        case .add:
            return "add"

        case .subtract:
            return "subtract"

        case .intersect:
            return "intersect"

        case .exclude:
            return "exclude"

        case .multiple(let operations):
            return W3C.CSS.Serialization.joined(operations, separator: ", ") { compositeOperation in compositeOperation.rawValue }

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.MaskComposite {

    public static let `default` = W3C.CSS.MaskComposite.add

    public static func values(_ operations: [CompositeOperation]) -> W3C.CSS.MaskComposite {
        if operations.count == 1 {
            switch operations[0] {
            case .add: return .add
            case .subtract: return .subtract
            case .intersect: return .intersect
            case .exclude: return .exclude
            }
        }
        return .multiple(operations)
    }

    public static func values(_ operations: CompositeOperation...) -> W3C.CSS.MaskComposite {
        values(operations)
    }
}
