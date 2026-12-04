public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum BlockSize: Property {

        case auto

        case lengthPercentage(LengthPercentage)

        case minContent

        case maxContent

        case fitContent

        case fitContentLength(LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.BlockSize {
    public static let property: String = "block-size"
}

extension W3C.CSS.BlockSize: CustomStringConvertible {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description

        case .minContent:
            return "min-content"

        case .maxContent:
            return "max-content"

        case .fitContent:
            return "fit-content"

        case .fitContentLength(let length):
            return "fit-content(\(length))"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BlockSize {

    public static func fitContentPx(_ px: Double) -> W3C.CSS.BlockSize {
        .fitContentLength(.px(px))
    }

    public static func fitContentPercent(_ percentage: W3C.CSS.Percentage) -> W3C.CSS.BlockSize {
        .fitContentLength(.percentage(percentage))
    }
}

extension W3C.CSS.BlockSize: W3C.CSS.LengthPercentageConvertible {}

/// A sizing or margin property accepts `anchor-size()` (CSS Anchor Positioning Level 1, section 4.1).
extension W3C.CSS.BlockSize: W3C.CSS.AnchorSizeConvertible {}
