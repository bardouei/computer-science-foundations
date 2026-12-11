# Algorithms

Import `Algorithms` for search, sorting and dynamic programming. Implementations are in [Sources/Algorithms](../Sources/Algorithms) and the tests are in [AlgorithmsTests](../Tests/AlgorithmsTests).

## Search and sort

```swift
import Algorithms

let values = [8, 3, 5, 3, 1]
let sorted = Sorting.merge(values)                 // [1, 3, 3, 5, 8]
Searching.linear(3, in: values)                    // Optional(1)
Searching.binary(3, in: sorted)                    // Optional(1)
Searching.binary(9, in: sorted)                    // nil

let records = [(2, "a"), (1, "b"), (2, "c")]
Sorting.merge(records, by: { $0.0 < $1.0 })        // [(1, "b"), (2, "a"), (2, "c")]
```

Binary search requires ascending input. Both searches return the first matching index. Binary search keeps a half-open interval and advances the lower bound only when the middle value is strictly less than the target. The two stable sorts retain the original order of equal elements.

## Dynamic programming

```swift
DynamicProgramming.fibonacci(10)                    // Optional(55)
DynamicProgramming.longestCommonSubsequence(
    Array("ABCBDAB"), Array("BDCABA")
)                                                   // 4
DynamicProgramming.minimumCoins(for: 6, using: [1, 3, 4]) // Optional(2)
```

Fibonacci uses two rolling values and returns `nil` for a negative index or a result above `UInt64.max`. LCS uses one row and preserves the prior diagonal before replacing an entry. Coin change finds the smallest number of coins using any denomination repeatedly. It returns `nil` for invalid input or an unreachable amount. For six with denominations one, three and four, choosing the largest coin first gives three coins, while the optimum uses two threes.

## Complexity

Let `n` be the search or sort input size, `m` and `n` be the two LCS lengths, `a` be the amount, and `k` be the number of distinct usable coin values.

| API | Time | Extra space |
|---|---:|---:|
| Linear search | O(n) | O(1) |
| Binary search | O(log n) | O(1) |
| Insertion sort | O(n) best, O(n²) worst | O(n) for the returned array |
| Merge sort | O(n log n) | O(n) |
| Heap-based sort | O(n log n) | O(n) |
| Fibonacci | O(n) until representability limit | O(1) |
| Longest common subsequence | O(mn) | O(min(m,n)) |
| Minimum coins | O(n + ak) including filtering the n supplied values | O(a + k) |

The heap-based implementation favors a reusable priority queue and a simple result array. Its storage cost differs from an in-place heapsort.
