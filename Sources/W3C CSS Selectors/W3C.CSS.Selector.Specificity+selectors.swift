public import W3C_CSS

extension W3C.CSS.Selector {
    public func specificity(parent: Specificity = .zero) -> Specificity {
        tail.reduce(head.specificity(parent: parent)) { $0 + $1.compound.specificity(parent: parent) }
    }
}

extension W3C.CSS.Selector.Compound {
    public func specificity(parent: W3C.CSS.Selector.Specificity = .zero) -> W3C.CSS.Selector.Specificity {
        parts.reduce(.zero) { $0 + $1.specificity(parent: parent) }
    }
}

extension W3C.CSS.Selector.List {
    public func specificity(parent: W3C.CSS.Selector.Specificity = .zero) -> W3C.CSS.Selector.Specificity {
        selectors.reduce(.zero) { max($0, $1.specificity(parent: parent)) }
    }
}

extension W3C.CSS.Selector.Simple {
    public func specificity(parent: W3C.CSS.Selector.Specificity = .zero) -> W3C.CSS.Selector.Specificity {
        switch self {
        case .universal, .namespacedUniversal: .zero
        case .nesting: parent
        case .type: .init(types: 1)
        case .id: .init(ids: 1)
        case .class, .attribute: .init(classes: 1)
        case .pseudoClass(let pseudo): pseudo.specificity(parent: parent)
        case .pseudoElement(let pseudo): pseudo.specificity(parent: parent)
        }
    }
}

extension W3C.CSS.Selector.Pseudo.Class {
    public func specificity(parent: W3C.CSS.Selector.Specificity = .zero) -> W3C.CSS.Selector.Specificity {
        let own = W3C.CSS.Selector.Specificity(classes: 1)
        switch (name, argument) {
        case ("where", _): return .zero
        case ("is", .selectors(let list)), ("not", .selectors(let list)): return list.specificity(parent: parent)

        case ("has", .relative(let relatives)):
            return relatives.reduce(.zero) { max($0, $1.selector.specificity(parent: parent)) }

        case (_, .nth(_, let list?)): return own + list.specificity(parent: parent)
        case (_, .selectors(let list)): return own + list.specificity(parent: parent)
        default: return own
        }
    }
}

extension W3C.CSS.Selector.Pseudo.Element {
    public func specificity(parent: W3C.CSS.Selector.Specificity = .zero) -> W3C.CSS.Selector.Specificity {
        let own = W3C.CSS.Selector.Specificity(types: 1)
        guard let argument else { return own }
        if name.hasPrefix("view-transition-"), argument == "*" { return .zero }
        guard name == "slotted" else { return own }
        do throws(W3C.CSS.Selector.Error) {
            return own + (try W3C.CSS.Selector.Compound(parsing: argument)).specificity(parent: parent)
        } catch {
            return own
        }
    }
}
