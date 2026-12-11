import DiscreteMathematics
import Testing

@Test func setsReportAllRelations() {
    #expect(SetTheory.relation(of: Set([1]), to: Set([1])) == .equal)
    #expect(SetTheory.relation(of: Set<Int>(), to: [1]) == .properSubset)
    #expect(SetTheory.relation(of: Set([1, 2]), to: [1]) == .properSuperset)
    #expect(SetTheory.relation(of: Set([1]), to: [2]) == .disjoint)
    #expect(SetTheory.relation(of: Set([1, 2]), to: [2, 3]) == .overlapping)
    #expect(SetTheory.cartesianProduct([1, 2], ["A", "B"]).map { "\($0)-\($1)" } == ["1-A", "1-B", "2-A", "2-B"])
    #expect(SetTheory.cartesianProduct([Int](), [1]).isEmpty)
}

@Test func implicationTruthTableHasStableAssignmentOrder() throws {
    let expression = Proposition.implies(.variable("P"), .variable("Q"))
    let rows = try expression.truthTable()
    #expect(rows.map(\.value) == [true, true, false, true])
    #expect(rows.map { $0.assignments["P"] } == [false, false, true, true])
    #expect(rows.map { $0.assignments["Q"] } == [false, true, false, true])
    #expect(try !expression.isTautology())
}

@Test func logicHandlesConstantsMissingVariablesAndLimits() throws {
    let variable = Proposition.variable("p")
    let excludedMiddle = Proposition.or(variable, .not(variable))
    #expect(try excludedMiddle.isTautology())
    #expect(try Proposition.literal(true).truthTable().map(\.value) == [true])
    #expect(try Proposition.equivalent(variable, variable).isTautology())
    #expect(throws: Proposition.EvaluationError.missingVariable("p")) {
        try Proposition.and(.literal(false), variable).evaluate(in: [:])
    }
    #expect(throws: Proposition.EvaluationError.truthTableTooLarge(variableCount: 1)) {
        try excludedMiddle.truthTable(maxVariables: 0)
    }
}

@Test func combinatoricsReturnsExactCountsAndSignalsOverflow() {
    #expect(Combinatorics.factorial(0) == 1)
    #expect(Combinatorics.factorial(5) == 120)
    #expect(Combinatorics.factorial(21) == nil)
    #expect(Combinatorics.permutations(5, taking: 2) == 20)
    #expect(Combinatorics.combinations(5, taking: 2) == 10)
    #expect(Combinatorics.combinations(5, taking: 3) == 10)
    #expect(Combinatorics.combinations(5, taking: 6) == nil)
    #expect(Combinatorics.combinations(67, taking: 33) == 14_226_520_737_620_288_370)
    #expect(Combinatorics.combinations(68, taking: 34) == nil)
}
