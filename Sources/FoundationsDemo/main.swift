import Algorithms
import DataStructures
import DiscreteMathematics
import ProblemSolving

let values = [8, 3, 5, 3, 1]
let sorted = Sorting.merge(values)
print("Sorted:", sorted)
print("First 3:", Searching.binary(3, in: sorted) as Any)
print("Fibonacci(10):", DynamicProgramming.fibonacci(10) as Any)

var graph = Graph<String>()
graph.addEdge(from: "A", to: "B")
graph.addEdge(from: "B", to: "C")
print("Shortest path:", graph.shortestPath(from: "A", to: "C") ?? [])

let proposition = Proposition.or(.variable("P"), .not(.variable("P")))
print("Excluded middle is a tautology:", try proposition.isTautology())
print("Choose 2 of 5:", Combinatorics.combinations(5, taking: 2) as Any)
print("Maximum subarray sum:", Practice.maximumSubarraySum([-2, 1, -3, 4, -1, 2, 1]) as Any)
