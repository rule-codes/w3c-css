public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension Container {
    /// How a size feature compares with a length (Media Queries Level 4, section 2.4.3, range syntax).
    public enum SizeComparison: Sendable, Hashable {
        case equalTo(LengthPercentage)
        case greaterThan(LengthPercentage)
        case lessThan(LengthPercentage)
        case greaterThanOrEqual(LengthPercentage)
        case lessThanOrEqual(LengthPercentage)
        /// Between two lengths, both included: `min <= feature <= max`.
        case range(min: LengthPercentage, max: LengthPercentage)
    }
}

extension Container.SizeComparison {
    func serialized(_ feature: String) -> String {
        switch self {
        case .equalTo(let value): "\(feature) = \(value)"
        case .greaterThan(let value): "\(feature) > \(value)"
        case .lessThan(let value): "\(feature) < \(value)"
        case .greaterThanOrEqual(let value): "\(feature) >= \(value)"
        case .lessThanOrEqual(let value): "\(feature) <= \(value)"
        case .range(let min, let max): "\(min) <= \(feature) <= \(max)"
        }
    }
}
