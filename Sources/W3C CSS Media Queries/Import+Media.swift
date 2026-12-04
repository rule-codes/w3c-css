public import W3C
public import W3C_CSS_Shared
public import W3C_CSS_Syntax

extension W3C.CSS.Import {

    /// The import with a media query list it holds under.
    public func media(_ media: W3C.CSS.Media) -> W3C.CSS.Import {
        var copy = self
        copy.mediaQueries = media.prelude
        return copy
    }

    public func media(_ medias: [W3C.CSS.Media]) -> W3C.CSS.Import {
        media(W3C.CSS.Media(medias.flatMap(\.queries)))
    }
}
