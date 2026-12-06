public import W3C_CSS
public import W3C_CSS_Syntax

extension W3C.CSS {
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
}

extension W3C.CSS.Layer {
    public static let identifier: String = "layer"

    public var prelude: String {
        W3C.CSS.Serialization.joined(names, separator: ", ") { path in
            W3C.CSS.Serialization.joined(path, separator: ".") { W3C.CSSOM.Ident($0).description }
        }
    }

    /// The statement that declares the layers in order: `@layer a, b;`.
    public var rule: W3C.CSS.Rule { .at(.init(Self.identifier, prelude)) }

    public static func declaring(_ names: String...) -> W3C.CSS.Layer {
        W3C.CSS.Layer(names: names.map { $0.split(separator: ".").map(String.init) })
    }

    public static let anonymous = W3C.CSS.Layer()

    public static let base = W3C.CSS.Layer("base")
    public static let layout = W3C.CSS.Layer("layout")
    public static let components = W3C.CSS.Layer("components")
    public static let utilities = W3C.CSS.Layer("utilities")
    public static let theme = W3C.CSS.Layer("theme")
    public static let reset = W3C.CSS.Layer("reset")

    public static func nested(_ parent: String, _ child: String) -> W3C.CSS.Layer {
        W3C.CSS.Layer(names: [[parent, child]])
    }
}

extension W3C.CSS.Layer {

    @_disfavoredOverload
    public static func / (lhs: W3C.CSS.Layer, rhs: String) -> W3C.CSS.Layer {
        lhs / W3C.CSS.Layer(rhs)
    }

    /// The right-hand layer nested in the left-hand one.
    @_disfavoredOverload
    public static func / (lhs: W3C.CSS.Layer, rhs: W3C.CSS.Layer) -> W3C.CSS.Layer {
        W3C.CSS.Layer(names: [(lhs.names.first ?? []) + (rhs.names.first ?? [])])
    }
}
