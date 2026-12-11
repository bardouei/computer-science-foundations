import DataStructures
import Testing

@Test func stackIsLIFOAndCopiesItsStorage() {
    var original = Stack<Int>()
    original.push(1)
    original.push(2)
    var copy = original
    #expect(copy.pop() == 2)
    #expect(original.top == 2)
    #expect(copy.pop() == 1)
    #expect(copy.pop() == nil)
    #expect(copy.isEmpty)
}

@Test func queuePreservesOrderAcrossCompactionAndReuse() {
    var queue = Queue<Int>()
    for value in 0..<100 {
        queue.enqueue(value)
    }
    for value in 0..<75 {
        #expect(queue.dequeue() == value)
    }
    queue.enqueue(100)
    #expect(queue.front == 75)
    #expect(queue.count == 26)
    for value in 75...100 {
        #expect(queue.dequeue() == value)
    }
    #expect(queue.dequeue() == nil)
    queue.enqueue(101)
    #expect(queue.dequeue() == 101)
}

@Test func queueCanStoreOptionalElements() {
    var queue = Queue<Int?>()
    queue.enqueue(nil)
    queue.enqueue(1)
    #expect(queue.front == .some(nil))
    #expect(queue.dequeue() == .some(nil))
    #expect(queue.dequeue() == .some(1))
    #expect(queue.dequeue() == .none)
}

@Test func heapRespectsBothOrderingsAndRetainsDuplicates() {
    var minimum = BinaryHeap<Int>(orderedBy: <)
    var maximum = BinaryHeap<Int>(orderedBy: >)
    for value in [3, 1, 5, 4, 1, 2] {
        minimum.insert(value)
        maximum.insert(value)
    }
    #expect(minimum.peek == 1)
    #expect(maximum.peek == 5)
    #expect((0..<6).compactMap { _ in minimum.removeFirst() } == [1, 1, 2, 3, 4, 5])
    #expect((0..<6).compactMap { _ in maximum.removeFirst() } == [5, 4, 3, 2, 1, 1])
    #expect(minimum.removeFirst() == nil)
}

@Test func searchTreeRemovesLeavesOneChildAndTwoChildren() {
    let tree = BinarySearchTree<Int>()
    for value in [5, 3, 8, 1, 4, 7, 9, 6] {
        #expect(tree.insert(value))
    }
    #expect(!tree.insert(5))
    #expect(tree.count == 8)
    #expect(tree.remove(1))
    #expect(tree.remove(3))
    #expect(tree.remove(5))
    #expect(!tree.remove(5))
    #expect(!tree.contains(5))
    #expect(tree.contains(6))
    #expect(tree.count == 5)
    #expect(tree.inOrder() == [4, 6, 7, 8, 9])
    for value in [4, 6, 7, 8, 9] {
        #expect(tree.remove(value))
    }
    #expect(tree.inOrder().isEmpty)
    #expect(tree.count == 0)
}

@Test func graphTraversesCyclesAndKeepsShortestPaths() {
    var graph = Graph<String>()
    for (from, to) in [("A", "B"), ("A", "C"), ("B", "D"), ("D", "C"), ("A", "B")] {
        graph.addEdge(from: from, to: to)
    }
    graph.addVertex("E")
    #expect(graph.neighbors(of: "A") == ["B", "C"])
    #expect(graph.breadthFirst(from: "A") == ["A", "B", "C", "D"])
    #expect(graph.depthFirst(from: "A") == ["A", "B", "D", "C"])
    #expect(graph.distances(from: "A") == ["A": 0, "B": 1, "C": 1, "D": 2])
    #expect(graph.shortestPath(from: "A", to: "D") == ["A", "B", "D"])
    #expect(graph.shortestPath(from: "A", to: "E") == nil)
    #expect(graph.shortestPath(from: "E", to: "E") == ["E"])
    #expect(graph.breadthFirst(from: "absent").isEmpty)
}

@Test func directedEdgesAndSelfLoopsAreHandled() {
    var graph = Graph<Int>(.directed)
    graph.addEdge(from: 1, to: 2)
    graph.addEdge(from: 2, to: 2)
    #expect(graph.breadthFirst(from: 2) == [2])
    #expect(graph.shortestPath(from: 2, to: 1) == nil)
    #expect(graph.shortestPath(from: 1, to: 2) == [1, 2])
}

@Test func graphCanTraverseAnOptionalVertex() {
    var graph = Graph<Int?>()
    graph.addEdge(from: nil, to: 1)
    graph.addEdge(from: 1, to: 2)
    #expect(graph.shortestPath(from: nil, to: 2) == [nil, 1, 2])
}
