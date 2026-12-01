public import W3C_CSS_Syntax

extension Import {

    /// The import with a media query list it holds under.
    public func media(_ media: Media) -> Import {
        var copy = self
        copy.mediaQueries = media.prelude
        return copy
    }

    public func media(_ medias: [Media]) -> Import {
        media(Media(medias.flatMap(\.queries)))
    }
}
