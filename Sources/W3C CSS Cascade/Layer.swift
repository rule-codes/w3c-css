public import W3C_CSS_Shared
public import W3C_CSS_Syntax

/// The `@layer` rule's prelude (CSS Cascading Level 5, section 6.4): the layer names, each a dotted path.
/// One name with rules is a block, given with `W3C.CSS.Rule.At(_:_:)`; names alone declare the order.
public struct Layer: AtRule {
    /// Each name as its path of segments: `["framework", "base"]` is `framework.base`.
    public var names: [[String]]

    public init(_ name: String) {
        self.names = [name.split(separator: ".").map(String.init)]
    }

    /// An anonymous layer.
    public init() {
        self.names = []
    }

    init(names: [[String]]) {
        self.names = names
    }
}

extension Layer {
    public static let identifier: String = "layer"

    public var prelude: String {
        names.map { $0.map { W3C.CSSOM.Ident($0).description }.joined(separator: ".") }.joined(separator: ", ")
    }

    /// The statement that declares the layers in order: `@layer a, b;`.
    public var rule: W3C.CSS.Rule { .at(.init(Self.identifier, prelude)) }

    public static func declaring(_ names: String...) -> Layer {
        Layer(names: names.map { $0.split(separator: ".").map(String.init) })
    }

    public static let anonymous = Layer()

    public static let base = Layer("base")
    public static let layout = Layer("layout")
    public static let components = Layer("components")
    public static let utilities = Layer("utilities")
    public static let theme = Layer("theme")
    public static let reset = Layer("reset")

    public static func nested(_ parent: String, _ child: String) -> Layer {
        Layer(names: [[parent, child]])
    }
}

extension Layer {

    @_disfavoredOverload
    public static func / (lhs: Layer, rhs: String) -> Layer {
        lhs / Layer(rhs)
    }

    /// The right-hand layer nested in the left-hand one.
    @_disfavoredOverload
    public static func / (lhs: Layer, rhs: Layer) -> Layer {
        Layer(names: [(lhs.names.first ?? []) + (rhs.names.first ?? [])])
    }
}
