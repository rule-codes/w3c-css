public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum SpeakAs: Property {

        case options(Options)

        case global(Global)

        public init(
            mode: SpeakingMode = .normal,
            punctuation: PunctuationMode = .auto
        ) {
            self = .options(Options(mode: mode, digits: false, punctuation: punctuation))
        }
    }
}

extension W3C.CSS.SpeakAs {
    public static let property: String = "speak-as"

}

extension W3C.CSS.SpeakAs.SpeakingMode {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .spellOut:
            return "spell-out"
        }
    }
}

extension W3C.CSS.SpeakAs.PunctuationMode {

    public var description: String {
        return rawValue
    }
}

extension W3C.CSS.SpeakAs.Options {

    public var description: String {
        if mode == .normal && !digits && punctuation == .auto {
            return "normal"
        }

        var components: [String] = []

        if mode != .normal {
            components.append(mode.description)
        }

        if digits {
            components.append("digits")
        }

        if punctuation != .auto {
            components.append(punctuation.description)
        }

        return components.isEmpty ? "normal" : components.joined(separator: " ")
    }
}

extension W3C.CSS.SpeakAs: CustomStringConvertible {

    public var description: String {
        switch self {
        case .options(let options):
            return options.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.SpeakAs {

    public static var normal: W3C.CSS.SpeakAs {
        .options(Options(mode: .normal, digits: false, punctuation: .auto))
    }

    public static var spellOut: W3C.CSS.SpeakAs {
        .options(Options(mode: .spellOut, digits: false, punctuation: .auto))
    }

    public static var literalPunctuation: W3C.CSS.SpeakAs {
        .options(Options(mode: .normal, digits: false, punctuation: .literalPunctuation))
    }

    public static var noPunctuation: W3C.CSS.SpeakAs {
        .options(Options(mode: .normal, digits: false, punctuation: .noPunctuation))
    }

    public static var digits: W3C.CSS.SpeakAs {
        .options(Options(mode: .normal, digits: true, punctuation: .auto))
    }
}
