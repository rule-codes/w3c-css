import W3C_CSS

extension W3C.CSS.GridTrackSize {
    static func lineNamedList(
        _ tracks: some Swift.Sequence<(before: String?, size: W3C.CSS.GridTrackSize, after: String?)>
    ) -> String {
        var result = ""
        var names = ""
        for track in tracks {
            if let before = track.before { W3C.CSS.Serialization.append(before, to: &names) }
            if !names.isEmpty {
                W3C.CSS.Serialization.append("[\(names)]", to: &result)
                names = ""
            }
            W3C.CSS.Serialization.append(track.size.description, to: &result)
            if let after = track.after { names = after }
        }
        if !names.isEmpty { W3C.CSS.Serialization.append("[\(names)]", to: &result) }
        return result
    }
}
