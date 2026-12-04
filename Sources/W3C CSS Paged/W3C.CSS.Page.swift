public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS {
    /// The `@page` rule (CSS Paged Media Level 3, section 4): a page selector and its descriptors, in the order set.
    public struct Page: DescriptorRule {
        /// The page selector, serialized: a page name, a pseudo-page, or empty for every page.
        public var selector: String
        public var descriptors: [Declaration] = []

        init(selector: String) {
            self.selector = selector
        }
    }
}

extension W3C.CSS.Page {
    public static let identifier: String = "page"

    public var prelude: String { selector }

    public static let all = W3C.CSS.Page(selector: "")

    public static let first = W3C.CSS.Page(selector: ":first")

    public static let left = W3C.CSS.Page(selector: ":left")

    public static let right = W3C.CSS.Page(selector: ":right")

    public static let blank = W3C.CSS.Page(selector: ":blank")

    public static func named(_ name: String) -> W3C.CSS.Page {
        W3C.CSS.Page(selector: W3C.CSSOM.Ident(name).description)
    }

    public func size(_ value: PageSize) -> W3C.CSS.Page {
        return setting("size", "\(value.rawValue)")
    }

    public func size(_ value: PageSize, _ orientation: PageOrientation) -> W3C.CSS.Page {
        return setting("size", "\(value.rawValue) \(orientation.rawValue)")
    }

    public func margin(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.Page {
        return setting("margin", "\(value)")
    }

    public func margin(
        top: W3C.CSS.LengthPercentage,
        right: W3C.CSS.LengthPercentage,
        bottom: W3C.CSS.LengthPercentage,
        left: W3C.CSS.LengthPercentage
    ) -> W3C.CSS.Page {
        return setting("margin", "\(top) \(right) \(bottom) \(left)")
    }

    public func marginTop(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.Page {
        return setting("margin-top", "\(value)")
    }

    public func marginRight(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.Page {
        return setting("margin-right", "\(value)")
    }

    public func marginBottom(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.Page {
        return setting("margin-bottom", "\(value)")
    }

    public func marginLeft(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.Page {
        return setting("margin-left", "\(value)")
    }

    public func pageOrientation(_ value: PageOrientation) -> W3C.CSS.Page {
        return setting("page-orientation", "\(value.rawValue)")
    }
}

extension W3C.CSS.Page {

    public enum PageSize: Hashable, Sendable {

        case a3
        case a4
        case a5
        case b4
        case b5

        case letter
        case legal
        case ledger

        case auto

        case custom(width: W3C.CSS.LengthPercentage, height: W3C.CSS.LengthPercentage)
    }

    public enum PageOrientation: String, Hashable, Sendable {
        case portrait
        case landscape
    }

    public enum MarginBox: String, Hashable, Sendable {

        case topLeftCorner = "top-left-corner"
        case topLeft = "top-left"
        case topCenter = "top-center"
        case topRight = "top-right"
        case topRightCorner = "top-right-corner"

        case bottomLeftCorner = "bottom-left-corner"
        case bottomLeft = "bottom-left"
        case bottomCenter = "bottom-center"
        case bottomRight = "bottom-right"
        case bottomRightCorner = "bottom-right-corner"

        case leftTop = "left-top"
        case leftMiddle = "left-middle"
        case leftBottom = "left-bottom"

        case rightTop = "right-top"
        case rightMiddle = "right-middle"
        case rightBottom = "right-bottom"
    }
}

extension W3C.CSS.Page.PageSize {
    public var rawValue: String {
        switch self {
        case .a3, .a4, .a5, .b4, .b5, .letter, .legal, .ledger, .auto:
            return rawValueEnum

        case .custom(let width, let height):
            return "\(width) \(height)"
        }
    }

    private var rawValueEnum: String {
        switch self {
        case .a3: return "A3"
        case .a4: return "A4"
        case .a5: return "A5"
        case .b4: return "B4"
        case .b5: return "B5"
        case .letter: return "letter"
        case .legal: return "legal"
        case .ledger: return "ledger"
        case .auto: return "auto"
        case .custom: return ""
        }
    }
}
