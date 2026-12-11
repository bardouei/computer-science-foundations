# Problem Solving

Four practice implementations cover patterns common in LeetCode and HackerRank exercises. Each API works with Swift values so it can be tested without platform-specific input or output. See the [source](../Sources/ProblemSolving) and [tests](../Tests/ProblemSolvingTests).

```swift
import ProblemSolving

Practice.twoSum([3, 3, 8], target: 6)                  // Optional((0, 1))
Practice.hasBalancedBrackets("sum([1, 2])")           // true
Practice.maximumSubarraySum([-2, 1, -3, 4, -1, 2, 1])  // Optional(6)
Practice.shortestReach(vertexCount: 4,
                       edges: [(1, 2), (2, 3)], start: 1) // Optional([6, 12, -1])
```

| Pattern | Invariant and edge cases | Time | Extra space |
|---|---|---:|---:|
| A pair sums to a target | Store the earliest index per value. Look up the complement before recording the current index. Skip a complement outside `Int`. | O(n) expected | O(n) |
| Balanced brackets | The stack contains unmatched opening delimiters. Ignore characters outside `()[]{}` and reject a closing delimiter without a matching opener. | O(n) | O(n) |
| Maximum subarray | The running value is the best sum ending at the current position. Start fresh if the previous sum was negative. Empty input or positive overflow returns `nil`. | O(n) | O(1) |
| Shortest reach | BFS gives the minimum number of edges. Multiply by the positive edge cost, keep vertex order, omit the start and use −1 for unreachable vertices. Invalid vertex IDs or overflow return `nil`. | O(V + E) traversal, plus duplicate checks during graph construction | O(V + E) |

The maximum-subarray function treats all-negative arrays as nonempty and returns their largest element. Shortest reach numbers vertices from 1 to `vertexCount` and uses a default edge cost of 6.
