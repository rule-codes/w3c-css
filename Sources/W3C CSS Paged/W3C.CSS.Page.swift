public import W3C_CSS
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public struct Page: DescriptorRule {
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

    public func size(_ value: Size) -> W3C.CSS.Page {
        return setting("size", value.description)
    }

    public func size(_ value: Size, _ orientation: Size.Orientation) -> W3C.CSS.Page {
        switch value {
        case .a3, .a4, .a5, .b4, .b5, .letter, .legal, .ledger:
            return setting("size", "\(value.description) \(orientation.rawValue)")

        case .auto:
            return setting("size", orientation.rawValue)

        case .custom:
            return setting("size", value.description)
        }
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

    public func pageOrientation(_ value: Orientation) -> W3C.CSS.Page {
        return setting("page-orientation", "\(value.rawValue)")
    }
}
