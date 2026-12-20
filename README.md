# Computer Science Foundations

[![Swift CI](https://github.com/bardouei/computer-science-foundations/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/bardouei/computer-science-foundations/actions/workflows/ci.yml)

[Contributing](CONTRIBUTING.md) · [Change log](CHANGELOG.md)

A Swift 6 package of study notes, executable examples and tested implementations for algorithms, data structures, discrete mathematics and problem solving. It uses the Swift standard library and has no external package dependencies.

## Run the examples and tests

From the repository root, use Swift 6.0 or a newer Swift 6 toolchain.

```sh
swift build
swift run foundations-demo
swift test
```

The executable demonstrates sorting and searching, Fibonacci, a shortest path, propositional logic, combinations and maximum subarray sum. The test suite covers empty input, duplicates, malformed arguments, disconnected components and integer overflow. The CI workflow runs the tests and demo on Linux.

## Study topics

| Guide | Topics | Try an edge case |
|---|---|---|
| [Algorithms](Algorithms/README.md) | Search, sorting, Fibonacci, longest common subsequence and coin change | [A greedy choice loses](Tests/AlgorithmsTests/AlgorithmsTests.swift#L43-L49). For 6, two 3s beat a 4 and two 1s. |
| [Data Structures](DataStructures/README.md) | Stack, queue, heap, search tree, graph traversal and shortest paths | [An isolated vertex](Tests/DataStructuresTests/DataStructuresTests.swift#L81-L95) has a path to itself, but none from another component. |
| [Discrete Mathematics](DiscreteMathematics/README.md) | Set relations, truth tables, factorials, permutations and combinations | [Overflow](Tests/DiscreteMathematicsTests/DiscreteMathematicsTests.swift#L37-L47) makes `factorial(21)` return `nil`. |
| [Problem Solving](ProblemSolving/README.md) | Two Sum, balanced brackets, maximum subarray and shortest reach | [All negative values](Tests/ProblemSolvingTests/PracticeTests.swift#L22-L28) give a maximum sum of `-2` for `[-3, -2, -9]`. |

Run one example by its test name, for instance

```sh
swift test --filter minimumCoinsHandlesGreedyCounterexampleAndImpossibleAmounts
```

The guides link to the library code and explain time and space complexity. Swift Package sources are in `Sources/`, and the test targets in `Tests/` mirror the four library products.

## Use a library from another Swift package

For sibling checkout directories, add the package and the product your target imports to its `Package.swift`.

```swift
dependencies: [.package(path: "../computer-science-foundations")],
targets: [
    .target(name: "StudyExamples", dependencies: [
        .product(name: "Algorithms", package: "computer-science-foundations")
    ])
]
```

```swift
import Algorithms

let sorted = Sorting.merge([8, 3, 5, 3, 1])
let firstThree = Searching.binary(3, in: sorted) // Optional(1)
```
