extension W3C.CSS.Declaration {
    /// The same declaration marked `!important` (CSS Cascading Level 4, section 6.4).
    public var important: W3C.CSS.Declaration {
        W3C.CSS.Declaration(name: name, value: value, isImportant: true)
    }
}
