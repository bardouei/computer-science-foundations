# Discrete Mathematics

Import `DiscreteMathematics` for set relations, propositional logic and exact combinatorics. See the [source](../Sources/DiscreteMathematics) and [tests](../Tests/DiscreteMathematicsTests).

## Sets

```swift
import DiscreteMathematics

let first: Set<Int> = [1, 2, 3]
let second: Set<Int> = [3, 4]
first.union(second)                              // {1, 2, 3, 4}
first.intersection(second)                       // {3}
first.subtracting(second)                        // {1, 2}
first.symmetricDifference(second)                // {1, 2, 4}
SetTheory.relation(of: first, to: second)        // .overlapping
SetTheory.cartesianProduct([1, 2], ["a", "b"])    // [(1,"a"), (1,"b"), (2,"a"), (2,"b")]
```

Swift's `Set` provides membership and unordered set operations. The module adds a relationship classifier and a Cartesian product that preserves the input array order. The empty set is a proper subset of any nonempty set even though their intersection is empty. Cartesian products take O(mn) time and space for input lengths m and n.

## Propositional logic

```swift
let p = Proposition.variable("P")
let q = Proposition.variable("Q")
let implication = Proposition.implies(p, q)
try implication.evaluate(in: ["P": true, "Q": false])  // false
try implication.truthTable().map(\.value)              // [true, true, false, true]
try Proposition.or(p, .not(p)).isTautology()             // true
```

Negation, conjunction, disjunction, implication and equivalence compose as an expression tree. Evaluation requires an assignment for every referenced variable. Truth-table rows order variable names lexicographically and enumerate false before true. With k variables there are 2ᵏ assignments. Each row evaluates the expression once and stores k Boolean values. The default limit is 12 variables. Raising it also raises the memory and time costs.

## Combinatorics

```swift
Combinatorics.factorial(5)                   // Optional(120)
Combinatorics.permutations(5, taking: 2)     // Optional(20)
Combinatorics.combinations(5, taking: 2)     // Optional(10)
```

Permutations count ordered selections without replacement. Combinations count unordered selections. Both accept `k = 0` and return one. Invalid arguments and results outside `UInt64` return `nil`. The combination recurrence cancels common factors before multiplying so intermediate products do not reject a representable answer. It uses min(k, n − k) steps, each with a greatest-common-divisor calculation, and constant auxiliary storage.
