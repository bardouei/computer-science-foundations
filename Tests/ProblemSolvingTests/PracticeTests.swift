import ProblemSolving
import Testing

@Test func twoSumUsesDistinctIndicesAndHandlesOverflow() {
    let match = Practice.twoSum([3, 3, 4], target: 6)
    #expect(match?.0 == 0)
    #expect(match?.1 == 1)
    #expect(Practice.twoSum([3], target: 6) == nil)
    #expect(Practice.twoSum([Int.min, 2], target: Int.max) == nil)
    let extremes = Practice.twoSum([Int.min, Int.max], target: -1)
    #expect(extremes?.0 == 0 && extremes?.1 == 1)
}

@Test func bracketsRespectNesting() {
    #expect(Practice.hasBalancedBrackets("text ([{}])"))
    #expect(Practice.hasBalancedBrackets(""))
    #expect(!Practice.hasBalancedBrackets("([)]"))
    #expect(!Practice.hasBalancedBrackets("]"))
    #expect(!Practice.hasBalancedBrackets("{"))
}

@Test func subarrayHandlesAllNegativeAndOverflowingSums() {
    #expect(Practice.maximumSubarraySum([-2, 1, -3, 4, -1, 2, 1, -5, 4]) == 6)
    #expect(Practice.maximumSubarraySum([-3, -2, -9]) == -2)
    #expect(Practice.maximumSubarraySum([]) == nil)
    #expect(Practice.maximumSubarraySum([Int.min, -1]) == -1)
    #expect(Practice.maximumSubarraySum([Int.max, 1]) == nil)
}

@Test func shortestReachReportsDistancesAndValidatesVertices() {
    #expect(Practice.shortestReach(vertexCount: 5, edges: [(1, 2), (2, 3), (2, 4)], start: 2)
            == [6, 6, 6, -1])
    #expect(Practice.shortestReach(vertexCount: 4, edges: [(1, 2), (2, 3)], start: 1, edgeCost: 4)
            == [4, 8, -1])
    #expect(Practice.shortestReach(vertexCount: 4, edges: [(5, 1)], start: 1) == nil)
    #expect(Practice.shortestReach(vertexCount: 4, edges: [], start: 0) == nil)
    #expect(Practice.shortestReach(vertexCount: 3, edges: [(1, 2), (2, 3)], start: 1, edgeCost: Int.max) == nil)
}
