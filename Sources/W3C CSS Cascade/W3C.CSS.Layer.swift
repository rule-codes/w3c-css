public import W3C_CSS
public import W3C_CSS_Syntax

extension W3C.CSS {
    @frozen public struct Layer: AtRule {
        public var names: [[String]]

        public init(_ name: String) {
            self.names = [Self.path(name)]
        }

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

    private static func path(_ name: String) -> [String] {
        guard name.utf8.contains(0x2E) else { return name.isEmpty ? [] : [name] }
        return name.split(separator: ".").map(String.init)
    }

    public var prelude: String {
        W3C.CSS.Serialization.joined(names, separator: ", ") { path in
            W3C.CSS.Serialization.joined(path, separator: ".") { W3C.CSSOM.Ident($0).description }
        }
    }

    public var rule: W3C.CSS.Rule {
        .at(.init(Self.identifier, prelude, names.isEmpty ? W3C.CSS.Rule.At.Block.rules([]) : nil))
    }

    public static func declaring(_ names: String...) -> W3C.CSS.Layer {
        W3C.CSS.Layer(names: names.map(path))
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

    @_disfavoredOverload
    public static func / (lhs: W3C.CSS.Layer, rhs: W3C.CSS.Layer) -> W3C.CSS.Layer {
        W3C.CSS.Layer(names: [(lhs.names.first ?? []) + (rhs.names.first ?? [])])
    }
}
