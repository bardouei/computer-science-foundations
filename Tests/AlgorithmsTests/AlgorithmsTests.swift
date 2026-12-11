import Algorithms
import Testing

@Test func searchesReturnTheFirstMatch() {
    let values = [1, 3, 3, 3, 7]
    #expect(Searching.linear(3, in: values) == 1)
    #expect(Searching.binary(3, in: values) == 1)
    #expect(Searching.binary(1, in: values) == 0)
    #expect(Searching.binary(7, in: values) == 4)
    #expect(Searching.binary(2, in: values) == nil)
    #expect(Searching.binary(8, in: values) == nil)
    #expect(Searching.linear(5, in: [Int]()) == nil)
    #expect(Searching.binary(5, in: [Int]()) == nil)
}

@Test(arguments: [[], [7], [7, 6, 5, 4], [1, 2, 3], [7, -1, 7, 5, 0, -1, Int.min, Int.max]])
func sortsMatchStandardLibrary(input: [Int]) {
    #expect(Sorting.insertion(input) == input.sorted())
    #expect(Sorting.merge(input) == input.sorted())
    #expect(Sorting.heap(input) == input.sorted())
}

@Test func mergeSortPreservesOrderWithinEqualKeys() {
    let input = [(2, "a"), (1, "b"), (2, "c"), (1, "d"), (2, "e")]
    #expect(Sorting.merge(input, by: { $0.0 < $1.0 }).map(\.1) == ["b", "d", "a", "c", "e"])
}

@Test func fibonacciHandlesBoundaries() {
    #expect(DynamicProgramming.fibonacci(-1) == nil)
    #expect(DynamicProgramming.fibonacci(0) == 0)
    #expect(DynamicProgramming.fibonacci(1) == 1)
    #expect(DynamicProgramming.fibonacci(10) == 55)
    #expect(DynamicProgramming.fibonacci(93) == 12_200_160_415_121_876_738)
    #expect(DynamicProgramming.fibonacci(94) == nil)
}

@Test func commonSubsequenceHandlesEmptyAndUnequalLengths() {
    #expect(DynamicProgramming.longestCommonSubsequence(Array("ABCBDAB"), Array("BDCABA")) == 4)
    #expect(DynamicProgramming.longestCommonSubsequence(Array("abc"), []) == 0)
    #expect(DynamicProgramming.longestCommonSubsequence([2], [1, 2, 3, 4]) == 1)
}

@Test func minimumCoinsHandlesGreedyCounterexampleAndImpossibleAmounts() {
    #expect(DynamicProgramming.minimumCoins(for: 6, using: [1, 3, 4, 3]) == 2)
    #expect(DynamicProgramming.minimumCoins(for: 3, using: [2, 4]) == nil)
    #expect(DynamicProgramming.minimumCoins(for: 0, using: []) == 0)
    #expect(DynamicProgramming.minimumCoins(for: 4, using: [0, 2]) == nil)
    #expect(DynamicProgramming.minimumCoins(for: -1, using: [1]) == nil)
}
