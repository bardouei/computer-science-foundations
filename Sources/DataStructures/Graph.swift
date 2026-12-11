/// An adjacency-list graph with deterministic traversal in edge insertion order.
public struct Graph<Vertex: Hashable> {
    public enum Kind {
        case directed
        case undirected
    }

    private var adjacency: [Vertex: [Vertex]] = [:]
    public let kind: Kind

    public init(_ kind: Kind = .undirected) {
        self.kind = kind
    }

    public mutating func addVertex(_ vertex: Vertex) {
        if adjacency[vertex] == nil {
            adjacency[vertex] = []
        }
    }

    public mutating func addEdge(from: Vertex, to: Vertex) {
        addVertex(from)
        addVertex(to)
        appendNeighbor(to, of: from)
        if kind == .undirected && from != to {
            appendNeighbor(from, of: to)
        }
    }

    public func neighbors(of vertex: Vertex) -> [Vertex] {
        adjacency[vertex] ?? []
    }

    public func breadthFirst(from start: Vertex) -> [Vertex] {
        breadthFirstSearch(from: start).order
    }

    public func depthFirst(from start: Vertex) -> [Vertex] {
        guard adjacency[start] != nil else { return [] }
        var stack = Stack<Vertex>()
        var seen: Set<Vertex> = []
        var order: [Vertex] = []
        stack.push(start)
        while let vertex = stack.pop() {
            guard seen.insert(vertex).inserted else { continue }
            order.append(vertex)
            for neighbor in neighbors(of: vertex).reversed() where !seen.contains(neighbor) {
                stack.push(neighbor)
            }
        }
        return order
    }

    public func distances(from start: Vertex) -> [Vertex: Int] {
        breadthFirstSearch(from: start).distances
    }

    public func shortestPath(from start: Vertex, to destination: Vertex) -> [Vertex]? {
        let search = breadthFirstSearch(from: start)
        guard search.distances[destination] != nil else { return nil }
        var path = [destination]
        var current = destination
        while let previous = search.parents[current] {
            path.append(previous)
            current = previous
        }
        return Array(path.reversed())
    }

    private func breadthFirstSearch(from start: Vertex)
        -> (order: [Vertex], distances: [Vertex: Int], parents: [Vertex: Vertex]) {
        guard adjacency[start] != nil else { return ([], [:], [:]) }
        var order: [Vertex] = []
        var distances = [start: 0]
        var parents: [Vertex: Vertex] = [:]
        var queue = Queue<(Vertex, Int)>()
        queue.enqueue((start, 0))
        while let (vertex, distance) = queue.dequeue() {
            order.append(vertex)
            for neighbor in neighbors(of: vertex) where distances[neighbor] == nil {
                distances[neighbor] = distance + 1
                parents[neighbor] = .some(vertex)
                queue.enqueue((neighbor, distance + 1))
            }
        }
        return (order, distances, parents)
    }

    private mutating func appendNeighbor(_ neighbor: Vertex, of vertex: Vertex) {
        if adjacency[vertex]?.contains(neighbor) == false {
            adjacency[vertex, default: []].append(neighbor)
        }
    }
}
