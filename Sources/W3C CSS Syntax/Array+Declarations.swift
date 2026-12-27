package import W3C_CSS

extension [W3C.CSS.Declaration] {
    package mutating func set(_ declaration: W3C.CSS.Declaration) {
        if let index = firstIndex(where: { $0.name == declaration.name }) {
            self[index] = declaration
        } else {
            append(declaration)
        }
    }
}
