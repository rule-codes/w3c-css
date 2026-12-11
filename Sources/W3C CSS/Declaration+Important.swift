extension W3C.CSS.Declaration {
    public var important: W3C.CSS.Declaration {
        W3C.CSS.Declaration(name: name, value: value, isImportant: true)
    }
}
