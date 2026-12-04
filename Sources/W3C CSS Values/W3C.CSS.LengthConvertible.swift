public import W3C_CSS_Shared
public import W3C_CSS_Variables

extension W3C.CSS {
    public protocol LengthConvertible: CalculationConvertible {

        static func length(_ length: Length) -> Self
    }
}

extension W3C.CSS.LengthConvertible {

    public init(_ length: W3C.CSS.Length) {
        self = .length(length)
    }
}

extension W3C.CSS.LengthConvertible {

    public static func px(_ value: Double) -> Self { .length(.px(value)) }

    public static func em(_ value: Double) -> Self { .length(.em(value)) }

    public static func rem(_ value: Double) -> Self { .length(.rem(value)) }

    public static func vw(_ value: Double) -> Self { .length(.vw(value)) }

    public static func vh(_ value: Double) -> Self { .length(.vh(value)) }

    public static func vmin(_ value: Double) -> Self { .length(.length(value, .vmin)) }

    public static func vmax(_ value: Double) -> Self { .length(.length(value, .vmax)) }

    public static func cm(_ value: Double) -> Self { .length(.length(value, .cm)) }

    public static func mm(_ value: Double) -> Self { .length(.length(value, .mm)) }

    public static func `in`(_ value: Double) -> Self { .length(.length(value, .`in`)) }

    public static func pt(_ value: Double) -> Self { .length(.length(value, .pt)) }

    public static func pc(_ value: Double) -> Self { .length(.length(value, .pc)) }

    public static func ex(_ value: Double) -> Self { .length(.length(value, .ex)) }

    public static func ch(_ value: Double) -> Self { .length(.length(value, .ch)) }

    public static func lh(_ value: Double) -> Self { .length(.length(value, .lh)) }

    public static func q(_ value: Double) -> Self { .length(.length(value, .q)) }

    public static func cap(_ value: Double) -> Self { .length(.length(value, .cap)) }

    public static func ic(_ value: Double) -> Self { .length(.length(value, .ic)) }

    public static func rlh(_ value: Double) -> Self { .length(.length(value, .rlh)) }

    public static func dvw(_ value: Double) -> Self { .length(.length(value, .dvw)) }

    public static func dvh(_ value: Double) -> Self { .length(.length(value, .dvh)) }

    public static func svw(_ value: Double) -> Self { .length(.length(value, .svw)) }

    public static func svh(_ value: Double) -> Self { .length(.length(value, .svh)) }

    public static func lvw(_ value: Double) -> Self { .length(.length(value, .lvw)) }

    public static func lvh(_ value: Double) -> Self { .length(.length(value, .lvh)) }

}

extension W3C.CSS.LengthConvertible {
    public static func calc(_ calculation: W3C.CSS.Calculation) -> Self {
        .length(.calculation(calculation))
    }

    /// The length a custom property holds: `var(--name)`.
    public static func variable(_ variable: W3C.CSS.Variable<W3C.CSS.Length>) -> Self {
        .length(.variable(variable))
    }

    /// The length a custom property holds, or `fallback` where it is not set.
    public static func variable(_ variable: W3C.CSS.Variable<W3C.CSS.Length>, fallback: W3C.CSS.Length) -> Self {
        .length(.variable(variable, fallback: fallback))
    }
}
