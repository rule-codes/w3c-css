public import W3C_CSS_Shared

extension W3C.CSS {
    public enum FontFeatureSettings: Property {

        case normal

        /// Features in the order written.
        case features([Feature])

        case global(Global)

        public init(_ featureTag: String, _ value: FeatureValue?) {
            self = .features([Feature(featureTag, value)])
        }

        public init(_ features: KeyValuePairs<String, FeatureValue?>) {
            self.init(features: features.map { Feature($0.key, $0.value) })
        }

        public init(_ features: KeyValuePairs<String, Int>) {
            self.init(features: features.map { Feature($0.key, .integer($0.value)) })
        }

        private init(features: [Feature]) {
            self = features.isEmpty ? .normal : .features(features)
        }
    }
}

extension W3C.CSS.FontFeatureSettings {
    /// One feature: its four-letter tag and, when given, its value.
    public struct Feature: Sendable, Hashable {
        public let tag: String
        public let value: W3C.CSS.FeatureValue?

        public init(_ tag: String, _ value: W3C.CSS.FeatureValue? = nil) {
            self.tag = tag
            self.value = value
        }
    }
}

extension W3C.CSS.FontFeatureSettings {
    public static let property: String = "font-feature-settings"
}

extension W3C.CSS.FeatureValue {
    public var description: String {
        switch self {
        case .integer(let value):
            return "\(value)"

        case .on:
            return "on"

        case .off:
            return "off"
        }
    }
}
extension W3C.CSS.FeatureValue: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        self = .integer(value)
    }
}

extension W3C.CSS.FontFeatureSettings: CustomStringConvertible {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .features(let features):
            let featureStrings = features.map { feature -> String in
                let valueStr = feature.value.map { " \($0)" } ?? ""
                return W3C.CSSOM.String(feature.tag).description + valueStr
            }
            return featureStrings.joined(separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.FontFeatureSettings {

    public static func smallCaps() -> Self {
        .features([Feature("smcp")])
    }

    public static func allSmallCaps() -> Self {
        .features([Feature("c2sc"), Feature("smcp")])
    }

    public static func slashedZero() -> Self {
        .features([Feature("zero")])
    }

    public static func historical() -> Self {
        .features([Feature("hist")])
    }

    public static func disableLigatures() -> Self {
        .features([Feature("liga", .off)])
    }

    public static func tabularFigures() -> Self {
        .features([Feature("tnum")])
    }

    public static func fractions() -> Self {
        .features([Feature("frac")])
    }

    public static func stylisticSet(_ number: Int) -> Self {
        guard number >= 1 && number <= 20 else {
            return .normal
        }

        let numStr = String(number)
        let paddedNum = numStr.count == 1 ? "0" + numStr : numStr
        let setName = "ss" + paddedNum
        return .features([Feature(setName)])
    }
}
