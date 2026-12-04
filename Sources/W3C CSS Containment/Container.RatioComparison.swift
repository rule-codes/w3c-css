public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.Container {
    /// How the aspect ratio compares with a ratio.
    public enum RatioComparison: Sendable, Hashable {
        case equalTo(Int, Int)
        case greaterThan(Int, Int)
        case lessThan(Int, Int)
        case greaterThanOrEqual(Int, Int)
        case lessThanOrEqual(Int, Int)
    }
}

extension W3C.CSS.Container.RatioComparison {
    var serialized: String {
        switch self {
        case .equalTo(let width, let height): "aspect-ratio = \(width) / \(height)"
        case .greaterThan(let width, let height): "aspect-ratio > \(width) / \(height)"
        case .lessThan(let width, let height): "aspect-ratio < \(width) / \(height)"
        case .greaterThanOrEqual(let width, let height): "aspect-ratio >= \(width) / \(height)"
        case .lessThanOrEqual(let width, let height): "aspect-ratio <= \(width) / \(height)"
        }
    }
}
