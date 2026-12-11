public indirect enum Proposition: Equatable, Sendable {
    case variable(String)
    case literal(Bool)
    case not(Proposition)
    case and(Proposition, Proposition)
    case or(Proposition, Proposition)
    case implies(Proposition, Proposition)
    case equivalent(Proposition, Proposition)

    public enum EvaluationError: Error, Equatable {
        case missingVariable(String)
        case truthTableTooLarge(variableCount: Int)
    }

    public struct TruthRow: Equatable, Sendable {
        public let assignments: [String: Bool]
        public let value: Bool
    }

    public func evaluate(in assignments: [String: Bool]) throws -> Bool {
        switch self {
        case let .variable(name):
            guard let value = assignments[name] else { throw EvaluationError.missingVariable(name) }
            return value
        case let .literal(value):
            return value
        case let .not(operand):
            return try !operand.evaluate(in: assignments)
        case let .and(left, right):
            let first = try left.evaluate(in: assignments)
            let second = try right.evaluate(in: assignments)
            return first && second
        case let .or(left, right):
            let first = try left.evaluate(in: assignments)
            let second = try right.evaluate(in: assignments)
            return first || second
        case let .implies(left, right):
            let first = try left.evaluate(in: assignments)
            let second = try right.evaluate(in: assignments)
            return !first || second
        case let .equivalent(left, right):
            return try left.evaluate(in: assignments) == right.evaluate(in: assignments)
        }
    }

    public var variables: Set<String> {
        switch self {
        case let .variable(name): [name]
        case .literal: []
        case let .not(operand): operand.variables
        case let .and(left, right), let .or(left, right),
             let .implies(left, right), let .equivalent(left, right):
            left.variables.union(right.variables)
        }
    }

    /// Lists false before true, with variable names ordered lexicographically.
    /// The default limit bounds the exponential size of the result.
    public func truthTable(maxVariables: Int = 12) throws -> [TruthRow] {
        let names = variables.sorted()
        guard names.count <= maxVariables, names.count < Int.bitWidth - 1 else {
            throw EvaluationError.truthTableTooLarge(variableCount: names.count)
        }
        return try (0..<(1 << names.count)).map { bits in
            var assignments: [String: Bool] = [:]
            for (index, name) in names.enumerated() {
                assignments[name] = bits & (1 << (names.count - index - 1)) != 0
            }
            return TruthRow(assignments: assignments, value: try evaluate(in: assignments))
        }
    }

    public func isTautology(maxVariables: Int = 12) throws -> Bool {
        try truthTable(maxVariables: maxVariables).allSatisfy(\.value)
    }
}
