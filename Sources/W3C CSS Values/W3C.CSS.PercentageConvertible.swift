public import W3C
public import W3C_CSS_Shared

extension W3C.CSS {
    public protocol PercentageConvertible {
        static func percentage(_ percentage: W3C.CSS.Percentage) -> Self
    }
}

extension W3C.CSS.PercentageConvertible {

    public init(_ percentage: W3C.CSS.Percentage) {
        self = .percentage(percentage)
    }
}

extension W3C.CSS.PercentageConvertible {

    public static var zero: Self { .init(.zero) }

    public static var half: Self { .init(.half) }

    public static var full: Self { .init(.full) }

    public static func percent(_ percent: W3C.CSS.Percentage) -> Self {
        .percentage(percent)
    }
}
