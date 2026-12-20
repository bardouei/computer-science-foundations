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

| Guide | What is implemented |
|---|---|
| [Algorithms](Algorithms/README.md) | Linear and first-match binary search, insertion, merge and heap-based sorting, Fibonacci, longest common subsequence and minimum coin change |
| [Data Structures](DataStructures/README.md) | Stack, queue, binary heap, binary search tree, directed and undirected graphs, BFS, DFS and unweighted shortest paths |
| [Discrete Mathematics](DiscreteMathematics/README.md) | Set relations and products, propositional evaluation and truth tables, factorials, permutations and combinations |
| [Problem Solving](ProblemSolving/README.md) | Two Sum, balanced brackets, maximum subarray and shortest reach, with examples and edge cases |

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
