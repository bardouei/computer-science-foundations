public enum SetTheory {
    public enum Relation: Equatable {
        case equal
        case properSubset
        case properSuperset
        case disjoint
        case overlapping
    }

    /// Equal and proper subset/superset relations take precedence over disjointness.
    public static func relation<T: Hashable>(of first: Set<T>, to second: Set<T>) -> Relation {
        if first == second { return .equal }
        if first.isStrictSubset(of: second) { return .properSubset }
        if first.isStrictSuperset(of: second) { return .properSuperset }
        return first.isDisjoint(with: second) ? .disjoint : .overlapping
    }

    /// Returns every pair in input order.
    public static func cartesianProduct<First, Second>(
        _ first: [First], _ second: [Second]
    ) -> [(First, Second)] {
        first.flatMap { left in second.map { right in (left, right) } }
    }
}
