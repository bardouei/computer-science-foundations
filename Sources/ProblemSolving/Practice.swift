import DataStructures

public enum Practice {
    /// Returns the earliest completed pair of distinct indices.
    public static func twoSum(_ values: [Int], target: Int) -> (Int, Int)? {
        var indices: [Int: Int] = [:]
        for (index, value) in values.enumerated() {
            let (complement, overflow) = target.subtractingReportingOverflow(value)
            if !overflow, let earlier = indices[complement] {
                return (earlier, index)
            }
            if indices[value] == nil {
                indices[value] = index
            }
        }
        return nil
    }

    /// Validates (), [] and {} nesting. Other characters are ignored.
    public static func hasBalancedBrackets(_ text: String) -> Bool {
        let closing: [Character: Character] = [")": "(", "]": "[", "}": "{"]
        var opening = Stack<Character>()
        for character in text {
            if let expected = closing[character] {
                guard opening.pop() == expected else { return false }
            } else if "([{".contains(character) {
                opening.push(character)
            }
        }
        return opening.isEmpty
    }

    /// Returns the maximum sum of a nonempty contiguous subarray.
    public static func maximumSubarraySum(_ values: [Int]) -> Int? {
        guard let first = values.first else { return nil }
        var current = first
        var best = first
        for value in values.dropFirst() {
            let (candidate, overflow) = max(0, current).addingReportingOverflow(value)
            guard !overflow else { return nil }
            current = candidate
            best = max(best, current)
        }
        return best
    }

    /// Gives shortest reach distances in vertex order, excluding the start, with -1 for unreachable vertices.
    public static func shortestReach(
        vertexCount: Int, edges: [(Int, Int)], start: Int, edgeCost: Int = 6
    ) -> [Int]? {
        guard vertexCount > 0, edgeCost > 0 else { return nil }
        let vertices = 1...vertexCount
        guard vertices.contains(start) else { return nil }
        var graph = Graph<Int>()
        graph.addVertex(start)
        for (from, to) in edges {
            guard vertices.contains(from), vertices.contains(to) else { return nil }
            graph.addEdge(from: from, to: to)
        }
        let distances = graph.distances(from: start)
        var result: [Int] = []
        for vertex in vertices where vertex != start {
            guard let steps = distances[vertex] else {
                result.append(-1)
                continue
            }
            let (cost, overflow) = steps.multipliedReportingOverflow(by: edgeCost)
            guard !overflow else { return nil }
            result.append(cost)
        }
        return result
    }
}
